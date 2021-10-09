From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: install from release tarball
Date: Sat, 09 Oct 2021 09:24:00 +0000
Message-ID: <140921.rc725461848@nixpkgs.nixlore.dev>
In-Reply-To: <140921.patch.d148a3c59c8f@nixpkgs.nixlore.dev>
References: <140921@nixpkgs.nixlore.dev> <140921.patch.d148a3c59c8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140921#discussion_r725461848
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix b/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix
> @@ -1,28 +1,57 @@
> [...]
> +{ stdenv, lib, fetchurl, makeDesktopItem, makeWrapper, electron, libsecret }:
>  
>  let
>    pname = "tutanota-desktop";
>    version = "3.88.4";
> -  name = "tutanota-desktop-${version}";
> +
> +in stdenv.mkDerivation rec {

You do not need both `let ... in` and `rec`. Either one will do. See [1] and [2] for more information.

[1] https://nixos.wiki/wiki/Nix_Expression_Language#let_..._in_statement
[2] https://nixos.wiki/wiki/Nix_Expression_Language#rec_statement
