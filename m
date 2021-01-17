From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate use of stdenv.lib across Nixpkgs
Date: Sun, 17 Jan 2021 10:40:13 +0000
Message-ID: <108938.c761769134@nixpkgs.nixlore.dev>
In-Reply-To: <108938@nixpkgs.nixlore.dev>
References: <108938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108938#issuecomment-761769134
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just found out that counts stuff like `stdenv.libc` as well, so

```
$ for i in pkgs/*; do printf "%s %s\n" "$i" "$(rg '[sS]tdenv.*\.lib\b' "$i" | wc -l)"; done 
pkgs/applications 77
pkgs/build-support 84
pkgs/common-updater 1
pkgs/data 6
pkgs/desktops 0
pkgs/development 30640
pkgs/games 22
pkgs/misc 7
pkgs/os-specific 457
pkgs/pkgs-lib 0
pkgs/servers 7
pkgs/shells 0
pkgs/stdenv 1
pkgs/test 8
pkgs/tools 15
pkgs/top-level 0
```
