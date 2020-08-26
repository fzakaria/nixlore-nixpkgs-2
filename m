From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.autoapply: fix build
Date: Wed, 26 Aug 2020 10:57:24 +0000
Message-ID: <96355.rc477213262@nixpkgs.nixlore.dev>
In-Reply-To: <96355.patch.6b46d80113cb@nixpkgs.nixlore.dev>
References: <96355@nixpkgs.nixlore.dev> <96355.patch.6b46d80113cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96355#discussion_r477213262
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1444,6 +1444,12 @@ self: super: {
>    # So let's not go there any just disable the tests altogether.
>    hspec-core = dontCheck super.hspec-core;
>  
> +  # Missing a file required for tests in 0.4, fixed in 0.4.1
> +  # Also use correct dependency

Is it possible to just wait until nixpkgs is updated to autoapply-0.4.1?

Also, I think you'll need to mark `autoapply` as not broken.

Also, we usually like to target the `haskell-updates` branch for Haskell-related changes.
