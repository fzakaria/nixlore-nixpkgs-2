From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sozu: 0.11.56 -> 0.12.0, nixos/sozu: init
Date: Tue, 18 May 2021 02:42:26 +0000
Message-ID: <120010.rc633997267@nixpkgs.nixlore.dev>
In-Reply-To: <120010.patch.6e5fe142fb5b@nixpkgs.nixlore.dev>
References: <120010@nixpkgs.nixlore.dev> <120010.patch.6e5fe142fb5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120010#discussion_r633997267
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sozu.nix b/nixos/modules/services/networking/sozu.nix
> @@ -0,0 +1,479 @@
> [...]
> +        description = "Sozu - A HTTP reverse proxy, configurable at runtime, fast and safe, built in Rust.";
> +        after = [ "network.target" ];
> +        wants = [ "network.target" ];
> +        wantedBy = [ "multi-user.target" ];
> +        restartTriggers = [ cfg.configFile ];
> +
> +        serviceConfig = {
> +          PIDFile = "/run/sozu/sozu.pid";

Setting a hard coded value here works against the above options.
