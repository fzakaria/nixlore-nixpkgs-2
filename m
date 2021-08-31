From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmap: 7.91 -> 7.92
Date: Tue, 31 Aug 2021 19:34:56 +0000
Message-ID: <136279.c909547338@nixpkgs.nixlore.dev>
In-Reply-To: <136279@nixpkgs.nixlore.dev>
References: <136279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136279#issuecomment-909547338
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136279` at 7bcc7aad run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built successfully:

- crowbar
- gnome.gnome-nettool
- nmap
- nmap-graphical
- python38Packages.netmap
- python38Packages.python-nmap
- python39Packages.netmap
- python39Packages.python-nmap
- rmount
- rustscan

--------

Result of `nixpkgs-review pr 136279` at 7bcc7aad run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages built successfully:

- crowbar
- gnome.gnome-nettool
- nmap
- nmap-graphical
- nmapsi4
- python38Packages.netmap
- python38Packages.python-nmap
- python39Packages.netmap
- python39Packages.python-nmap
- rmount
- rustscan

  4 suggestions:

- warning: unused-argument

Unused argument: `makeWrapper`.
Near pkgs/tools/security/nmap/default.nix:7:3:
```
  |
7 | , makeWrapper ? null
  |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/security/nmap/default.nix:22:15:
```
   |
22 |   patches = [ ./zenmap.patch ]
   |               ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/tools/security/nmap/default.nix:14:3:
```
   |
14 |   name = "nmap${optionalString graphicalSupport "-graphical"}-${version}";
   |   ^
```
Near pkgs/tools/security/nmap/default.nix:15:3:
```
   |
15 |   version = "7.92";
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/security/nmap/default.nix:73:5:
```
   |
73 |     license     = licenses.gpl2;
   |     ^
```
