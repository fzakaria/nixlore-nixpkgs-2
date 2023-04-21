From: "misumisumi" <misumisumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty leaks packages into system environment
Date: Fri, 21 Apr 2023 06:20:48 +0000
Message-ID: <171972.c1517324462@nixpkgs.nixlore.dev>
In-Reply-To: <171972@nixpkgs.nixlore.dev>
References: <171972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171972#issuecomment-1517324462
X-GitHub-Login: misumisumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, indeed.
I had only checked nix-direnv.
I modified it a bit so that nix shell and nix-shell are not affected.
(Split by shell depth, need to set environment variable if startx is used)
```
 if [ -n "$DESKTOP_SESSION" ] && [ "$SHLVL" -eq 2 ] || [ "$SHLVL" -eq 1 ]; then
    PATH=$(echo "$PATH" | sed 's/\/nix\/store\/[a-zA-Z._0-9-]\+\/bin:\?//g' | sed 's/:$//')
    export PATH="$PATH"
fi
```
