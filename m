From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc901.haskell-language-server: Fix build
Date: Fri, 17 Sep 2021 14:26:19 +0000
Message-ID: <138271.rc711104122@nixpkgs.nixlore.dev>
In-Reply-To: <138271.patch.d71129e1af35@nixpkgs.nixlore.dev>
References: <138271@nixpkgs.nixlore.dev> <138271.patch.d71129e1af35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138271#discussion_r711104122
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
> @@ -104,14 +104,69 @@ self: super: {
> [...]
> +  #    (pkgs.fetchpatch {
> +  #      url = "https://github.com/lspitzner/czipwith/commit/b6245884ae83e00dd2b5261762549b37390179f8.patch";
> +  #      sha256 = "08rpppdldsdwzb09fmn0j55l23pwyls2dyzziw3yjc1cm0j5vic5";
> +  #    });
> +
> +  # https://github.com/mokus0/th-extras/pull/8
> +  th-extras = overrideCabal super.th-extras (old: {
> +      src = pkgs.fetchFromGitHub  {

maybe also change version to `unstable-YYYY-MM-DD`?
