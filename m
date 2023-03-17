From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Fri, 17 Mar 2023 01:58:55 +0000
Message-ID: <221109.rc1139561584@nixpkgs.nixlore.dev>
In-Reply-To: <221109.rc1138183451@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev> <221109.rc1138183451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#discussion_r1139561584
X-GitHub-Login: roberth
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

Probably `hostPlatform` is all you need to set. `target` is irrelevant, because NixOS systems don't install a compiler, let alone a cross compiler. It's unfortunate that it's `nixos-rebuild --target`. Perhaps that should be changed to `--host`.
