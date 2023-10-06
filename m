From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: test eval fixes
Date: Fri, 06 Oct 2023 21:33:05 +0000
Message-ID: <259460.rc1349337170@nixpkgs.nixlore.dev>
In-Reply-To: <259460.patch.80cc25eb51e5@nixpkgs.nixlore.dev>
References: <259460@nixpkgs.nixlore.dev> <259460.patch.80cc25eb51e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259460#discussion_r1349337170
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
> @@ -30,13 +30,15 @@ let
> [...]
> -              # Ensure we do not use aliases. Ideally this is only set
> -              # when the test framework is used by Nixpkgs NixOS tests.
> -              nixpkgs.config.allowAliases = false;
> -              # TODO: switch to nixpkgs.hostPlatform and make sure containers-imperative test still evaluates.
> -              nixpkgs.system = hostPkgs.stdenv.hostPlatform.system;
> -            };
> +            config = optionalAttrs (!config.node.pkgsReadOnly) (
> +              mkIf (!options.nixpkgs.pkgs.isDefined) {

Would it make sense to join these two conditionals, since neither of them seem to have an `else` clause?
