From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate use of stdenv.lib across Nixpkgs
Date: Wed, 27 Jan 2021 09:44:15 +0000
Message-ID: <108938.c768164156@nixpkgs.nixlore.dev>
In-Reply-To: <108938@nixpkgs.nixlore.dev>
References: <108938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108938#issuecomment-768164156
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When #110917 is merged, this will be the result

```ShellSession
$ for i in pkgs/*; do printf "%s %s\n" "$i" "$(rg '[sS]tdenv[a-zA-Z0-9]*\.lib\b' "$i" | wc -l)"; done
pkgs/applications 0
pkgs/build-support 0
pkgs/common-updater 0
pkgs/data 0
pkgs/desktops 0
pkgs/development 66
pkgs/games 0
pkgs/misc 0
pkgs/os-specific 0
pkgs/pkgs-lib 0
pkgs/servers 0
pkgs/shells 0
pkgs/stdenv 0
pkgs/test 0
pkgs/tools 0
pkgs/top-level 0
```

Three Nix files remain that use `stdenv.lib` directly.

```ShellSession
$ rg "[sS]tdenv[a-zA-Z0-9_'-]*\.lib\b" -lc | grep nix
pkgs/development/compilers/elm/packages/node-env.nix:22
pkgs/development/node-packages/node-env.nix:22
pkgs/development/web/newman/node-env.nix:22
```
