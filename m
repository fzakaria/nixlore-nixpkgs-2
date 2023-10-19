From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tkdiff: init at 5.6
Date: Thu, 19 Oct 2023 12:07:04 +0000
Message-ID: <259340.rc1365403820@nixpkgs.nixlore.dev>
In-Reply-To: <259340.rc1357525224@nixpkgs.nixlore.dev>
References: <259340@nixpkgs.nixlore.dev> <259340.rc1357525224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259340#discussion_r1365403820
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tk/tkdiff/package.nix b/pkgs/by-name/tk/tkdiff/package.nix
> @@ -0,0 +1,40 @@
> +{ diffutils, fetchurl, lib, makeBinaryWrapper, stdenv, tk, unzip }:
> +
> +stdenv.mkDerivation {
> +  pname = "tkdiff";
> +  version = "5.6-r189";
> +
> +  src = fetchurl {
> +    # 5.6 + fix to make "tkdiff /dev/null file" work again.

I think we can avoid the suffix. The patch is just  a bugfix, and we don't usually modify the version because of those.

For example this will prevent repology from telling you when the package is outdated.
