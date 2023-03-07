From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] authelia: init at 4.37.5
Date: Tue, 07 Mar 2023 23:28:14 +0000
Message-ID: <180469.rc1128735241@nixpkgs.nixlore.dev>
In-Reply-To: <180469.patch.f1a2adbcbb53@nixpkgs.nixlore.dev>
References: <180469@nixpkgs.nixlore.dev> <180469.patch.f1a2adbcbb53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180469#discussion_r1128735241
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/authelia.nix b/nixos/modules/services/web-servers/authelia.nix
> @@ -0,0 +1,397 @@
> [...]
> +  cfg = config.services.authelia;
> +
> +  format = pkgs.formats.yaml { };
> +  configFile = format.generate "config.yml" cfg.settings;
> +
> +  autheliaOpts = with lib; { name, ... }: {
> +    options = {
> +      enable = mkEnableOption (lib.mdDoc "Authelia instance");

> `with lib;`
> `lib.mdDoc`

Another day, another inexplicable idiosyncrasy.
