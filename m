From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] update blink and add related tool sipclients3
Date: Mon, 06 Sep 2021 22:03:01 +0000
Message-ID: <136924.rc703080246@nixpkgs.nixlore.dev>
In-Reply-To: <136924.patch.7e48cc9be6a3@nixpkgs.nixlore.dev>
References: <136924@nixpkgs.nixlore.dev> <136924.patch.7e48cc9be6a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136924#discussion_r703080246
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/blink/default.nix b/pkgs/applications/networking/instant-messengers/blink/default.nix
> @@ -1,68 +1,93 @@
> -{ lib, fetchdarcs, python2Packages, libvncserver, zlib
> -, gnutls, libvpx, makeDesktopItem, mkDerivationWith }:
> -
> -mkDerivationWith python2Packages.buildPythonApplication rec {
> +{ lib, python37Packages, libvncserver, xorg, makeDesktopItem

generally it's easier to override the interpreter. The package set can be referenced through `python.pkgs`
```suggestion
{ lib, python37, libvncserver, xorg, makeDesktopItem
```
