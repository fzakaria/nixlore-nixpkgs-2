From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {cc,bintools}-wrapper: Some fixes
Date: Thu, 02 Jul 2020 22:19:17 +0000
Message-ID: <92089.rc449290374@nixpkgs.nixlore.dev>
In-Reply-To: <92089.rc449259597@nixpkgs.nixlore.dev>
References: <92089@nixpkgs.nixlore.dev> <92089.rc449259597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92089#discussion_r449290374
X-GitHub-Login: veprbl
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

@vcunat See https://wiki.bash-hackers.org/syntax/pe#use_a_default_value 

> If you omit the `:` (colon), like shown in the second form, the default value is only used when the parameter was unset, not when it was empty.
