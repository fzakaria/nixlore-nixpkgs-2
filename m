From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/navidrome: init module and test
Date: Tue, 08 Dec 2020 01:41:39 +0000
Message-ID: <106008.rc537966794@nixpkgs.nixlore.dev>
In-Reply-To: <106008.patch.f78a7f1820e6@nixpkgs.nixlore.dev>
References: <106008@nixpkgs.nixlore.dev> <106008.patch.f78a7f1820e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106008#discussion_r537966794
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
> @@ -0,0 +1,59 @@
> [...]
> +        StateDirectory = "navidrome";
> +        RuntimeDirectory = "navidrome";
> +        RootDirectory = "/run/navidrome";
> +        ReadWritePaths = "";
> +        BindReadOnlyPaths = [
> +          builtins.storeDir
> +        ] ++ lib.optional (cfg.settings ? MusicFolder) cfg.settings.MusicFolder;
> +        CapabilityBoundingSet = "";

No longer required, provided by `upstream` unit. And others.
