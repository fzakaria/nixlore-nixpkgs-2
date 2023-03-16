From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Thu, 16 Mar 2023 04:07:10 +0000
Message-ID: <221109.rc1138092111@nixpkgs.nixlore.dev>
In-Reply-To: <221109.rc1135312412@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev> <221109.rc1135312412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#discussion_r1138092111
X-GitHub-Login: blaggacao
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

Wait, `lib` is `nonExtendedLib` do we really want to add feature flagging to that?!?

Currently, that's only used for `nixos` and we probably should make that an independent decision.
