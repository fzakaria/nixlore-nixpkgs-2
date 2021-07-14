From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node2nix: Remove `node_` prefix in buildNodePackage
Date: Wed, 14 Jul 2021 00:02:23 +0000
Message-ID: <129697.rc669187723@nixpkgs.nixlore.dev>
In-Reply-To: <129697.rc669187277@nixpkgs.nixlore.dev>
References: <129697@nixpkgs.nixlore.dev> <129697.rc669187277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129697#discussion_r669187723
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
> @@ -446,6 +447,11 @@ let
>          # Run post install hook, if provided
>          runHook postInstall
>        '';
> +
> +      meta = {
> +        # default to Node.js' platforms
> +        platforms = nodejs.meta.platforms;
> +      } // meta;

Oh, thats from https://github.com/svanderburg/node2nix/commit/58736093161f2d237c17e75a96529b018cd0ac64
