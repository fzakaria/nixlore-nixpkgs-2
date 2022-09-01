From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell runs old version
Date: Thu, 01 Sep 2022 13:23:24 +0000
Message-ID: <189221.c1234276971@nixpkgs.nixlore.dev>
In-Reply-To: <189221@nixpkgs.nixlore.dev>
References: <189221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189221#issuecomment-1234276971
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As I said `nix-instantiate --eval -E '(import <nixos-unstable> {}).lib.version'` on your normal user will _likely_ give a different output to your root user
```
[root@gaming:~]# nix-instantiate --eval -E '(import <nixos-unstable> {}).lib.version'
"22.11pre405311.97747d3209e"
```
```
[davidak@gaming:~]$ nix-instantiate --eval -E '(import <nixos-unstable> {}).lib.version'
"22.11pre405311.97747d3209e"
```
no, that's not it

that is also the lastest channel version at [97747d3209ef](https://github.com/NixOS/nixpkgs/commit/97747d3209efde533f7b1b28f1be11619f556a06)
```
[davidak@gaming:~]$ nix-channel --list

```
the normal has no channel configured

> Or it could be a case of having overrides in your `~/.config/nixpkgs/config.nix`?
```
[davidak@gaming:~]$ cat ~/.config/nixpkgs/config.nix
{ allowUnfree = true; }
```
so the channel has no issue and the package also does not have an issue (works with `nix run`). what is going on here?
