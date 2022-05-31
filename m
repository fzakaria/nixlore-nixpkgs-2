From: "Slabity" <Slabity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: fix PATH for mount script
Date: Tue, 31 May 2022 02:23:26 +0000
Message-ID: <175548.c1141602300@nixpkgs.nixlore.dev>
In-Reply-To: <175548@nixpkgs.nixlore.dev>
References: <175548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175548#issuecomment-1141602300
X-GitHub-Login: Slabity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anyone's curious, the programs that this script needs are `getopt` and `mount` from `util-linux`, `tail` and `head` from `coreutils`, and `awk` from `gawk`. Also of course the `bcachefs` command from its own package. Here is the script in full:
```bash
#!/bin/bash

join_by()
{
    local IFS="$1"
    shift
    echo "$*"
}

args=$(getopt -u -o 'sfnvo:t:N:' -n 'mount.bcachefs' -- "$@")
if [ $? -ne 0 ]; then
    echo 'Terminating...' >&2
    exit 1
fi

read -r -a argv <<< "$args"

for i in ${!argv[@]}; do
    [[ ${argv[$i]} == '--' ]] && break
done

i=$((i+1))

if [[ $((i + 2)) < ${#argv[@]} ]]; then
    echo "Insufficient arguments"
    exit 1
fi

UUID=${argv[$i]}

if [[ ${UUID//-/} =~ ^[[:xdigit:]]{32}$ ]]; then
    PARTS=()

    for part in $(tail -n +3 /proc/partitions|awk '{print $4}'); do
	uuid_line=$(bcachefs show-super /dev/$part|& head -n1)

	if [[ $uuid_line =~ $UUID ]]; then
	    PARTS+=(/dev/$part)
	fi
    done

    if [[ ${#PARTS[@]} == 0 ]]; then
	echo "uuid $UUID not found"
	exit 1
    fi

    argv[$i]=$(join_by : "${PARTS[@]}")
fi

exec mount -i -t bcachefs ${argv[@]}
```
