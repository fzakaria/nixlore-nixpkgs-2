From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `haskellPackages.lsp_2_1_0_0`: fix build
Date: Mon, 11 Sep 2023 11:22:23 +0000
Message-ID: <254464.rc1321393688@nixpkgs.nixlore.dev>
In-Reply-To: <254464.patch.bee45170a50f@nixpkgs.nixlore.dev>
References: <254464@nixpkgs.nixlore.dev> <254464.patch.bee45170a50f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254464#discussion_r1321393688
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -704,6 +704,11 @@ self: super: builtins.intersectAttrs super {
>      librarySystemDepends = drv.librarySystemDepends or [] ++ [ pkgs.cyrus_sasl.dev ];
>    }) super.LDAP);
> 
> +  # lsp 2.1.0.0 requires lsp-types >= 2.0.1 & < 2.1
> +  lsp_2_1_0_0 = super.lsp_2_1_0_0.overrideScope (hfinal: hprev: {
> +    lsp-types = hfinal.lsp-types_2_0_1_0;
> +  });

We generally ask for Haskell-related PRs to be based on the `haskell-updates` branch.

In the `haskell-updates` branch, `haskellPackages.lsp` is already 2.1.0.0, so I don't think this PR is necessary?  (It may become necessary when a new version of `lsp` is released, and we have some package/user that specifically wants to use `lsp-2.1.0.0`, but in general it likely won't be necessary.)
