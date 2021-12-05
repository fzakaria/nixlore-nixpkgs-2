From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/archisteamfarm: init; ASF-ui: init; ArchiSteamFarm: 5.1.5.3 -> 5.2.0.10 & fix build on aarch-64
Date: Sun, 05 Dec 2021 00:41:15 +0000
Message-ID: <148541.rc762494935@nixpkgs.nixlore.dev>
In-Reply-To: <148541.rc762493683@nixpkgs.nixlore.dev>
References: <148541@nixpkgs.nixlore.dev> <148541.rc762493683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148541#discussion_r762494935
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/asf.nix b/nixos/modules/services/games/asf.nix
> @@ -0,0 +1,203 @@
> [...]
> +          enable = mkEnableOption
> +            "Wheter to start the web-ui. This is the preffered way of configuring things such as the steam guard token";
> +
> +          package = mkOption {
> +            type = types.package;
> +            default = pkgs.ASF-ui;
> +            description =
> +              "Web ui package to use. Contents must be in $out/lib/dist.";

This doesn't work, did you mean `''${...}`?
But I also find this confusing, since we have `cfg.web-ui.package` and a description that would hardcode ASF-ui would give the impression we don't respect the option
