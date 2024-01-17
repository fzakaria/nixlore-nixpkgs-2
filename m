From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tachidesk-server: init at 0.7.0
Date: Wed, 17 Jan 2024 00:40:47 +0000
Message-ID: <257733.rc1454265782@nixpkgs.nixlore.dev>
In-Reply-To: <257733.patch.2920ae5b5baf@nixpkgs.nixlore.dev>
References: <257733@nixpkgs.nixlore.dev> <257733.patch.2920ae5b5baf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257733#discussion_r1454265782
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tachidesk-server.nix b/nixos/modules/services/web-apps/tachidesk-server.nix
> @@ -0,0 +1,235 @@
> [...]
> +let
> +  cfg = config.services.tachidesk-server;
> +  inherit (lib) mkOption mdDoc mkEnableOption mkIf types;
> +in
> +{
> +  options = {
> +    services.tachidesk-server = {
> +      enable = mkEnableOption (mdDoc "A free and open source manga reader server that runs extensions built for Tachiyomi.");

`mkEnableOption` automatically prepends "Whether to enable", a capitalized `A` would seem a bit out of place.

```suggestion
      enable = mkEnableOption (mdDoc "Tachidesk, a free and open source manga reader server that runs extensions built for Tachiyomi.");
```
