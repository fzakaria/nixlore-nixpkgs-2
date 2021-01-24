From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate use of stdenv.lib across Nixpkgs
Date: Sun, 24 Jan 2021 02:29:51 +0000
Message-ID: <108938.c766279037@nixpkgs.nixlore.dev>
In-Reply-To: <108938@nixpkgs.nixlore.dev>
References: <108938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108938#issuecomment-766279037
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More accurate regex: (the one above captures stuff like `stdenv.cc.cc.lib`

```
$ for i in pkgs/*; do printf "%s %s\n" "$i" "$(rg '[sS]tdenv[a-zA-Z0-9]*\.lib\b' "$i" | wc -l)"; done
pkgs/applications 0
pkgs/build-support 36
pkgs/common-updater 0
pkgs/data 0
pkgs/desktops 0
pkgs/development 94
pkgs/games 0
pkgs/misc 1
pkgs/os-specific 0
pkgs/pkgs-lib 0
pkgs/servers 0
pkgs/shells 0
pkgs/stdenv 1
pkgs/test 0
pkgs/tools 0
pkgs/top-level 0
```
