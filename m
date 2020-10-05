From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilem: init at 2.0
Date: Mon, 05 Oct 2020 08:32:50 +0000
Message-ID: <99572.rc499428782@nixpkgs.nixlore.dev>
In-Reply-To: <99572.patch.81ef443d05db@nixpkgs.nixlore.dev>
References: <99572@nixpkgs.nixlore.dev> <99572.patch.81ef443d05db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99572#discussion_r499428782
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/tilem/default.nix b/pkgs/misc/emulators/tilem/default.nix
> @@ -0,0 +1,66 @@
> +{ stdenv, fetchurl, runCommand, lib, libarchive, autoreconfHook,
> +  pkgconfig, glib, libusb1, darwin, acl, lzma, bzip2, gnome2 }:
> +
> +let
> +  tilibs = fetchurl {

```suggestion
  tilibs = buildins.fetchTarball {
```
`buildins.fetchTarball` fetches & extracts a tarball, I believe that's what you were looking for? `sha256` will need to be adjusted.
