From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hercules-ci-*, cachix: nix: 2.3 -> 2.4
Date: Wed, 10 Nov 2021 16:57:19 +0000
Message-ID: <145383.rc746794429@nixpkgs.nixlore.dev>
In-Reply-To: <145383.patch.f4c24b78d337@nixpkgs.nixlore.dev>
References: <145383@nixpkgs.nixlore.dev> <145383.patch.f4c24b78d337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145383#discussion_r746794429
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -935,11 +935,11 @@ self: super: builtins.intersectAttrs super {
> [...]
> +  cachix = addBuildDepends (generateOptparseApplicativeCompletion "cachix" (super.cachix.override { nix = pkgs.nix_2_4; })) [ pkgs.nlohmann_json ];
>  
> -  hercules-ci-agent = super.hercules-ci-agent.override { nix = pkgs.nix_2_3; };
> -  hercules-ci-cnix-expr = super.hercules-ci-cnix-expr.override { nix = pkgs.nix_2_3; };
> -  hercules-ci-cnix-store = super.hercules-ci-cnix-store.override { nix = pkgs.nix_2_3; };
> +  hercules-ci-agent = addBuildDepends (appendConfigureFlag (super.hercules-ci-agent.override { nix = pkgs.nix_2_4; }) "-fnix-2_4") [ pkgs.nlohmann_json ];
> +  hercules-ci-cnix-expr = addBuildDepends (appendConfigureFlag (super.hercules-ci-cnix-expr.override { nix = pkgs.nix_2_4; }) "-fnix-2_4") [ pkgs.nlohmann_json ];
> +  hercules-ci-cnix-store = addBuildDepends (appendConfigureFlag (super.hercules-ci-cnix-store.override { nix = pkgs.nix_2_4; }) "-fnix-2_4") [ pkgs.nlohmann_json ];

I'm not against it, but I'm curious why pin to `nix_2_4` instead of just using `nix`?
