From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] birdwatcher: init at 2.2.4, alice-lg: init at 6.0.0, nixos/birdwatcher: init, nixos/alice-lg: init
Date: Mon, 01 May 2023 16:22:05 +0000
Message-ID: <226830.rc1181694875@nixpkgs.nixlore.dev>
In-Reply-To: <226830.rc1173656682@nixpkgs.nixlore.dev>
References: <226830@nixpkgs.nixlore.dev> <226830.rc1173656682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226830#discussion_r1181694875
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/birdwatcher.nix b/nixos/modules/services/networking/birdwatcher.nix
> @@ -0,0 +1,131 @@
> [...]
> +
> +with lib;
> +
> +let
> +  cfg = config.services.birdwatcher;
> +in
> +{
> +  meta.buildDocsInSandbox = false;

Becuase in the line 64 because the test suggested doing that, before some one in the nixpkgs matrix room explained to me how I can properly escape `${pkgs.bird}` with `''${pkgs.bird}`. I can probably remove it now and it should still build.
