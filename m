From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] authelia: init at 4.37.5
Date: Wed, 08 Mar 2023 20:59:26 +0000
Message-ID: <180469.rc1130017221@nixpkgs.nixlore.dev>
In-Reply-To: <180469.rc1128735241@nixpkgs.nixlore.dev>
References: <180469@nixpkgs.nixlore.dev> <180469.rc1128735241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180469#discussion_r1130017221
X-GitHub-Login: 06kellyjac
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

And I guess you've never missed one line 🙃
