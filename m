From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Fri, 17 Mar 2023 01:10:10 +0000
Message-ID: <221109.rc1139518215@nixpkgs.nixlore.dev>
In-Reply-To: <221109.rc1138184728@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev> <221109.rc1138184728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#discussion_r1139518215
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
> @@ -3,27 +3,34 @@ testModuleArgs@{ config, lib, hostPkgs, nodes, ... }:
> [...]
> -          testModuleArgs.config.extraBaseModules
> -        ];
> +      modules = [
> +        { nixpkgs = { inherit system; }; }
> +        config.defaults
> +        testModules
> +        # TODO (during review): clarify what contract is being actually consumed here (and replace this line with an explanation)
> +        { _module.args.baseModules = lib.mkForce (baseModules ++ testModules); }

I think I meed to investigate that part and understand it better 😊
