From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zeronsd: init module and package
Date: Mon, 11 Sep 2023 18:55:08 +0000
Message-ID: <253610.rc1321954554@nixpkgs.nixlore.dev>
In-Reply-To: <253610.patch.d093ce26be24@nixpkgs.nixlore.dev>
References: <253610@nixpkgs.nixlore.dev> <253610.patch.d093ce26be24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253610#discussion_r1321954554
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zeronsd.nix b/nixos/modules/services/networking/zeronsd.nix
> @@ -0,0 +1,119 @@
> [...]
> +  options.services.zeronsd.servedNetworks = mkOption {
> +    default = [];
> +    example = [ "a8a2c3c10c1a68de" ];
> +    type = lib.types.listOf lib.types.str;
> +    description = lib.mdDoc "List of ZeroTier Network IDs to start zeronsd instance for.";
> +  };
> +
> +  options.services.zeronsd.settings = lib.mkOption {

This (and more): You can either `lib.mkOption` or `inherit (lib) mkOption`, but why do both?
