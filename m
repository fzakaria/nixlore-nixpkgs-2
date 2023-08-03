From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add Nixpkgs invocation helper modules
Date: Thu, 03 Aug 2023 16:56:58 +0000
Message-ID: <231940.rc1283478626@nixpkgs.nixlore.dev>
In-Reply-To: <231940.patch.740953402c9a@nixpkgs.nixlore.dev>
References: <231940@nixpkgs.nixlore.dev> <231940.patch.740953402c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231940#discussion_r1283478626
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/module/module.nix b/pkgs/top-level/module/module.nix
> @@ -0,0 +1,174 @@
> [...]
> +        The Nixpkgs flake uses this to return the actual `legacyPackages.''${hostPlatform}` set *if* an equivalent Nixpkgs set would be constructed - ie the other options are all defaults.
> +      '';
> +      internal = true;
> +      default = { pkgs, ... }: pkgs;
> +      example = literalExpression ''
> +        { pkgs, inputsSet, ... }:
> +          if lib.mapAttrs (_: _: null) (builtins.removeAttrs inputsSet ["hostPlatform"])
> +             != { hostPlatform = null; }

Seems wrong, but could also be done with `builtins.removeAttrs inputsSet [ "hostPlatform" ] != { }`
