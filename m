From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Sat, 18 Mar 2023 19:41:10 +0000
Message-ID: <221109.rc1141122431@nixpkgs.nixlore.dev>
In-Reply-To: <221109.rc1139467382@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev> <221109.rc1139467382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#discussion_r1141122431
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/eval-config-system.nix b/nixos/lib/eval-config-system.nix
> @@ -0,0 +1,56 @@
> [...]
> +let
> +
> +  # Base: Use the miminal module evaluation
> +  evalModulesMinimal = (import ./default.nix {
> +    inherit lib;
> +    # Implicit use of feature is noted in implementation.
> +    featureFlags.minimalModules = { };
> +  }).evalModules;

This is the legitimate new place of the invocation, `nixos/lib/eval-config.nix` now calls this file as `evalSystemConfiguration` as a dogfooding measure.
