From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-generate-config: Add nixpkgs.hostPlatform to hardware-configuration.nix
Date: Wed, 15 Jun 2022 05:26:31 +0000
Message-ID: <177672.rc897548073@nixpkgs.nixlore.dev>
In-Reply-To: <177672.patch.c9fea8c03cd7@nixpkgs.nixlore.dev>
References: <177672@nixpkgs.nixlore.dev> <177672.patch.c9fea8c03cd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177672#discussion_r897548073
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -55,9 +55,27 @@ let
> [...]
> -    inherit (cfg) config overlays localSystem crossSystem;
> -  };
> +  defaultPkgs =
> +    if opt.hostPlatform.isDefined
> +    then
> +      let isCross = cfg.buildPlatform != cfg.hostPlatform;
> +          systemArgs =
> +            if isCross == builtins.trace opt.buildPlatform true

Still want the trace?
