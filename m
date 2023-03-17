From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Fri, 17 Mar 2023 00:01:18 +0000
Message-ID: <221109.rc1139467382@nixpkgs.nixlore.dev>
In-Reply-To: <221109.patch.ded13d30e517@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev> <221109.patch.ded13d30e517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#discussion_r1139467382
X-GitHub-Login: roberth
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

Was it necessary to move this?
If we leave the minimal evaluation function where it was, that makes the PR easier to understand.
