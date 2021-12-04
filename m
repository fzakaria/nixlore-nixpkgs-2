From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/archisteamfarm: init; ASF-ui: init; ArchiSteamFarm: 5.1.5.3 -> 5.2.0.10 & fix build on aarch-64
Date: Sat, 04 Dec 2021 18:11:40 +0000
Message-ID: <148541.rc762451280@nixpkgs.nixlore.dev>
In-Reply-To: <148541.rc762430559@nixpkgs.nixlore.dev>
References: <148541@nixpkgs.nixlore.dev> <148541.rc762430559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148541#discussion_r762451280
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/asf.nix b/nixos/modules/services/games/asf.nix
> @@ -0,0 +1,200 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +
> +    users = {
> +      users.asf = {
> +        home = cfg.dataDir;
> +        createHome = true;

So I remove the createHome, and instead pass StateDirectory to the service? As far as I can tell it wants a literal name of the dir, not a path. Is there some way to programmatically get the name without `dirname` (which i don't have at build-time)?
