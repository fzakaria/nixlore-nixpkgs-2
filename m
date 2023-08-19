From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty leaks packages into system environment
Date: Sat, 19 Aug 2023 06:47:40 +0000
Message-ID: <171972.c1684864312@nixpkgs.nixlore.dev>
In-Reply-To: <171972@nixpkgs.nixlore.dev>
References: <171972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171972#issuecomment-1684864312
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Repeating this here from the terminator issue, since most of the discussion of workarounds has been here:
```bash
if [ "$(basename "$(readlink "/proc/$PPID/exe")")" -eq ".kitty-wrapped" ]; then
    PATH=$(echo "$PATH" | sed 's/\/nix\/store\/[a-zA-Z._0-9-]\+\/bin:\?//g' | sed 's/:$//')
fi
```
Should be a more accurate condition than @misumisumi's above. It's still not perfect, though. If you start a kitty instance from inside a nix-shell, for example, it will remove things it shouldn't. A more nuanced `sed` command might be able to help with that, based on the predictability of what kitty's wrapper adds to the `PATH`.
