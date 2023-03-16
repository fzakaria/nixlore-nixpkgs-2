From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Thu, 16 Mar 2023 06:34:35 +0000
Message-ID: <221109.rc1138184728@nixpkgs.nixlore.dev>
In-Reply-To: <221109.patch.b9a7ee3b5076@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev> <221109.patch.b9a7ee3b5076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#discussion_r1138184728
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

Ok, I guess I actually found it later myself: `nixosOptionsDoc`.

If that'd the only contract consumer, this then seems misplaced and superfluous inside `nixos/lib/testing/nodes.nix`. Or am I missing something?
