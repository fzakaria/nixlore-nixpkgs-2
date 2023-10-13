From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tkdiff: init at 5.6
Date: Fri, 13 Oct 2023 03:42:21 +0000
Message-ID: <259340.rc1357723642@nixpkgs.nixlore.dev>
In-Reply-To: <259340.rc1357525224@nixpkgs.nixlore.dev>
References: <259340@nixpkgs.nixlore.dev> <259340.rc1357525224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259340#discussion_r1357723642
X-GitHub-Login: ghost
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

thanks! I changed version -> `5.6-patch-189`, do you have a better suggestion? changed to download stable release and apply the patch.
