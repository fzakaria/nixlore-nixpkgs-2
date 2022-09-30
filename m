From: "CollinDewey" <CollinDewey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ventoy-bin: 1.0.79 -> 1.0.80
Date: Fri, 30 Sep 2022 15:41:53 +0000
Message-ID: <192381.c1263732550@nixpkgs.nixlore.dev>
In-Reply-To: <192381@nixpkgs.nixlore.dev>
References: <192381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192381#issuecomment-1263732550
X-GitHub-Login: CollinDewey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In VentoyPlugson.sh,

```bash
if [ "$1" = "__vbash__" ]; then
    shift
else
    if readlink /bin/sh | grep -q bash; then
        :
    else
        exec /bin/bash $0 "__vbash__" "$@"
    fi
elif echo $machine | egrep -q 'mips64'; then
    TOOLDIR=mips64el
fi

OLDDIR=$(pwd)

machine=$(uname -m)
if echo $machine | egrep -q 'aarch64|arm64'; then
    TOOLDIR=aarch64
elif echo $machine | egrep -q 'x86_64|amd64'; then
    TOOLDIR=x86_64
elif echo $machine | egrep -q 'i[3-6]86'; then
    TOOLDIR=i386
else
    echo "Unsupported machine type $machine"    
    exit 1
fi
```
As you should be able to see, the patch 001-add-mips64.diff is applying to the incorrect line, due to the addition of the new block of code at the top.
