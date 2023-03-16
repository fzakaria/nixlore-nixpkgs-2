From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Thu, 16 Mar 2023 06:32:30 +0000
Message-ID: <221109.rc1138183451@nixpkgs.nixlore.dev>
In-Reply-To: <221109.patch.b9a7ee3b5076@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev> <221109.patch.b9a7ee3b5076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#discussion_r1138183451
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
> @@ -3,27 +3,34 @@ testModuleArgs@{ config, lib, hostPkgs, nodes, ... }:
> [...]
> -              # Ensure we do not use aliases. Ideally this is only set
> -              # when the test framework is used by Nixpkgs NixOS tests.
> -              nixpkgs.config.allowAliases = false;
> -            })
> -          testModuleArgs.config.extraBaseModules
> -        ];
> +      modules = [
> +        { nixpkgs = { inherit system; }; }

I need help with critically reviewing each instance of `nixpkgs.system` as to whether it should be `nixpkgs.localSystem` or `nixpkgs.targetSystem`, as `nixpkgs.system` is being discouraged, we should do this right away, instead of making an additional refactoring step, setting foot on a discouraged island.
