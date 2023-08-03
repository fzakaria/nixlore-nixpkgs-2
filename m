From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add Nixpkgs invocation helper modules
Date: Thu, 03 Aug 2023 17:14:51 +0000
Message-ID: <231940.rc1283496746@nixpkgs.nixlore.dev>
In-Reply-To: <231940.patch.740953402c9a@nixpkgs.nixlore.dev>
References: <231940@nixpkgs.nixlore.dev> <231940.patch.740953402c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231940#discussion_r1283496746
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/module/module.nix b/pkgs/top-level/module/module.nix
> @@ -0,0 +1,174 @@
> [...]
> +
> +let
> +  inherit (lib) mkOption types literalExpression;
> +
> +  optDefaultPrio = (lib.mkOptionDefault null).priority;
> +
> +  isCross = config.buildPlatform != config.hostPlatform;
> +  systemArgs =

Let's have a comment here mentioning that this is a bit of a hack and should be moved into the pkgs entrypoint function definition
