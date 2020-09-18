From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.logging-effect: fix dependency resolution
Date: Fri, 18 Sep 2020 11:16:05 +0000
Message-ID: <98205.rc490877183@nixpkgs.nixlore.dev>
In-Reply-To: <98205.patch.66ff03f93d96@nixpkgs.nixlore.dev>
References: <98205@nixpkgs.nixlore.dev> <98205.patch.66ff03f93d96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98205#discussion_r490877183
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1360,6 +1360,10 @@ self: super: {
>      extraPrefix = "";
>    });
>  
> +  logging-effect = markUnbroken (super.logging-effect.override {
> +    unliftio-core = super.unliftio-core_0_2_0_1;
> +  });

Is this for ZHF?  If so, then it is basically fine as it is (assuming you will just commit straight to the `release-20.09` branch).

If this isn't for ZHF, and you just want this fixed in `master`, can you do the following?

1. Change the base branch on github to `haskell-updates` (and probably rebase on `haskell-updates` as well).

2. Instead of using `markUnbroken` in this file, remove `logging-effect` from the `broken-packages` list in `configuration-hackage2nix.nix`.

    The `hackage-packages.nix` file gets regenerated daily on the `haskell-updates` branch. Since you've removed `logging-effect` from the list of broken packages, next time `hackage-packages.nix` is regenerated, it will be regenerated without the `logging-effect` package having `broken = true;`.
