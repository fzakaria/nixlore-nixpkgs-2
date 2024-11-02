From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Refactor platformio fix ide
Date: Sat, 02 Nov 2024 17:23:23 +0000
Message-ID: <237313.c2453054408@nixpkgs.nixlore.dev>
In-Reply-To: <237313@nixpkgs.nixlore.dev>
References: <237313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237313#issuecomment-2453054408
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spector700 @CodePidgy 

I made a quick&dirty fix in my env flake: https://github.com/ppenguin/nixenvs/blob/main/dev/devshell-pio-arduino-fhs.nix

I'm short on time to do it well, also I haven't really tested it, but `avrdude` and `pio` run in the shell and `code` starts the `pio` plugin.

Run int like so:
`.envrc`
```sh
#!/usr/bin/env bash

PRJROOT="$(git rev-parse --show-toplevel)"
FLAKE=github:ppenguin/nixenvs

# avoid a "load loop" of direnv when the new fhs env is entered
# https://github.com/direnv/direnv/issues/992
if [ -z "$IN_NIX_SHELL" ]; then
	use flake $FLAKE\#pio-arduino-fhs
fi

export PRJROOT
```
