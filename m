From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] haskellPackages.taffybar: overrides to fix build
Date: Mon, 16 Nov 2020 02:22:39 +0000
Message-ID: <103898.rc523862600@nixpkgs.nixlore.dev>
In-Reply-To: <103898.rc523757359@nixpkgs.nixlore.dev>
References: <103898@nixpkgs.nixlore.dev> <103898.rc523757359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103898#discussion_r523862600
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1470,6 +1470,45 @@ self: super: {
>    pandoc-types = self.pandoc-types_1_21;
>    rfc5051 = self.rfc5051_0_2;
>  
> +  # 2020-11-15: Taffybar and gi-* dependencies need these overrides to
> +  # be compatible with haskell-gi-base 0.24.
> +  taffybar = markUnbroken (appendPatch super.taffybar (pkgs.fetchpatch {

OK great - makes sense - done.
