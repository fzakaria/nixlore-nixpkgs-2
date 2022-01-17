From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlauncher: init at 2.839
Date: Mon, 17 Jan 2022 13:44:03 +0000
Message-ID: <152744.c1014563454@nixpkgs.nixlore.dev>
In-Reply-To: <152744@nixpkgs.nixlore.dev>
References: <152744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152744#issuecomment-1014563454
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case, until they don't block aternos this doesn't seem to be a problem

BTW I did a script to ping check how many of those servers are online

```bash
#!/usr/bin/env nix-shell
#! nix-shell -i bash -p curl jq

curl "https://repo.tlauncher.org/update/downloads/configs/servers.json" 2> /dev/null | grep 'address' | sed 's/^[^:]*: "\([^":]*\)[^$]*$/\1/g' | tr '[:upper:]' '[:lower:]' | sort | uniq | while read -r line; do
    ping "$line" -c 1 > /dev/null 2> /dev/null && printf "OK" || printf "FAIL"
    printf " $line"
    printf "\n"
done
```
