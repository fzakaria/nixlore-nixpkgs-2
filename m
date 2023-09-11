From: "raehik" <raehik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: unbreak posix-api
Date: Mon, 11 Sep 2023 12:56:12 +0000
Message-ID: <249745.rc1321509225@nixpkgs.nixlore.dev>
In-Reply-To: <249745.rc1320549621@nixpkgs.nixlore.dev>
References: <249745@nixpkgs.nixlore.dev> <249745.rc1320549621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249745#discussion_r1321509225
X-GitHub-Login: raehik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2738,9 +2738,12 @@ self: super: {
> [...]
> -  # raehik has a fix pending: https://github.com/andrewthad/posix-api/pull/14
> -  posix-api = dontCheck super.posix-api;
> +  posix-api = super.posix-api.overrideScope (lself: lsuper: {
> +    primitive-unlifted = lself.primitive-unlifted_2_1_0_0;
> +
> +    # need new run-st because old requires primitive-unlifted <0.2
> +    run-st = lself.run-st_0_1_3_2;
> +  });

Oh, I see @cdepillabout . I didn't think about that. I don't believe I need posix-api, I think it came up as a broken package with lots of uses on the build report.

I wouldn't mind if you closed this if it's not useful. Or, maybe we could "pin" it as `posix-api_x_y_z`? (Even though the pin would be for the overrides rather than the version.)
