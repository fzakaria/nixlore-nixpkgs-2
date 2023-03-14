From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Tue, 14 Mar 2023 10:17:01 +0000
Message-ID: <221109.rc1135312412@nixpkgs.nixlore.dev>
In-Reply-To: <221109.r1338921475@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev> <221109.r1338921475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#discussion_r1135312412
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/eval-config-standard.nix b/nixos/lib/eval-config-standard.nix
> @@ -0,0 +1,68 @@
> [...]
> +let
> +
> +  # Base: Use the miminal module evaluation
> +  evalModulesMinimal = (import ./default.nix {
> +    inherit lib;
> +    # Implicit use of feature is noted in implementation.
> +    featureFlags.minimalModules = { };
> +  }).evalModules;

We should have something like this:

```suggestion
  evalModulesMinimal = (lib.withFeatureFlags { minimalModules = { }; }).evalModules;
```
