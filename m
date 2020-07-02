From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {cc,bintools}-wrapper: Some fixes
Date: Thu, 02 Jul 2020 20:50:21 +0000
Message-ID: <92089.rc449259597@nixpkgs.nixlore.dev>
In-Reply-To: <92089.patch.704daf7a6e4e@nixpkgs.nixlore.dev>
References: <92089@nixpkgs.nixlore.dev> <92089.patch.704daf7a6e4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92089#discussion_r449259597
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -228,58 +231,56 @@ stdenv.mkDerivation {
>          *) echo "Multiple dynamic linkers found for platform '${targetPlatform.config}'." >&2;;
>        esac
>  
> -      if [ -n "''${dynamicLinker:-}" ]; then
> +      if [ -n "''${dynamicLinker-}" ]; then

I'm mainly curious... this dash is some kind of special operator?  I can't find this one in `man bash`.
