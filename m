From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/create_ap: add module
Date: Tue, 19 Apr 2022 14:10:28 +0000
Message-ID: <168510.rc853124812@nixpkgs.nixlore.dev>
In-Reply-To: <168510.patch.2c8c5e22eb50@nixpkgs.nixlore.dev>
References: <168510@nixpkgs.nixlore.dev> <168510.patch.2c8c5e22eb50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168510#discussion_r853124812
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/create_ap.nix b/nixos/modules/services/networking/create_ap.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +let
> +  cfg = config.services.create_ap;
> +  configFile = pkgs.writeText "create_ap.conf" (generators.toKeyValue { } cfg.settings);
> +in {
> +  options = {
> +    services.create_ap = {
> +      enable = mkEnableOption "Open wifi hotspots using create_ap";

```suggestion
      enable = mkEnableOption "setup wifi hotspots using create_ap";
```
