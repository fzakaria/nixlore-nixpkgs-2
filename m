From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/archisteamfarm: init; ASF-ui: init; ArchiSteamFarm: 5.1.5.3 -> 5.2.0.10 & fix build on aarch-64
Date: Sat, 04 Dec 2021 14:22:30 +0000
Message-ID: <148541.rc762431342@nixpkgs.nixlore.dev>
In-Reply-To: <148541.patch.7d1d2fe2f8c9@nixpkgs.nixlore.dev>
References: <148541@nixpkgs.nixlore.dev> <148541.patch.7d1d2fe2f8c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148541#discussion_r762431342
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/asf.nix b/nixos/modules/services/games/asf.nix
> @@ -0,0 +1,200 @@
> [...]
> +    dataDir = mkOption {
> +      type = types.path;
> +      default = "/var/lib/asf";
> +      description = "State directory of Archis-Steam-Farm";
> +    };
> +
> +    config = mkOption {
> +      type = types.attrs;

Community consensus was to call this option `settings` instead of `config`: see https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md for details.

```suggestion
    settings = mkOption {
      type = let format = pkgs.formats.json {}; in format.type;
```
