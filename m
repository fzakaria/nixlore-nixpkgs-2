From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/navidrome: init module and test
Date: Fri, 08 Jan 2021 14:37:11 +0000
Message-ID: <106008.rc553979434@nixpkgs.nixlore.dev>
In-Reply-To: <106008.rc537966794@nixpkgs.nixlore.dev>
References: <106008@nixpkgs.nixlore.dev> <106008.rc537966794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106008#discussion_r553979434
X-GitHub-Login: Sohalt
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

Upstream does indeed not have this yet.
And the mentioned PR which adds it (https://github.com/deluan/navidrome/pull/677) has not been merged yet.
