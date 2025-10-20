From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/pam: add pwquality
Date: Mon, 20 Oct 2025 23:04:50 +0000
Message-ID: <158513.rc2446317990@nixpkgs.nixlore.dev>
In-Reply-To: <158513.patch.d1a069c8d3bd@nixpkgs.nixlore.dev>
References: <158513@nixpkgs.nixlore.dev> <158513.patch.d1a069c8d3bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158513#discussion_r2446317990
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -202,6 +204,61 @@ let
> [...]
> +            '';
> +          };
> +
> +          settings = lib.mkOption {
> +            default = config.security.pam.pwquality.settings;
> +            defaultText = lib.literalExpression "config.security.pam.pwquality.settings";
> +            type = pwqualityConf.type;
> +            apply = pwqualityConf.pamApply;

nit: I missed this (`pamApply`) on my first pass through the new version. It would be nice to comment explaining what it does here. That way, if/when this option gets refactored out as part of bigger PAM refactors, this `apply` is less likely to be accidentally dropped.
