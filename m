From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ulogd: init at 2.0.8
Date: Fri, 23 Dec 2022 19:37:23 +0000
Message-ID: <207453.rc1056621719@nixpkgs.nixlore.dev>
In-Reply-To: <207453.patch.bcbedfeefc21@nixpkgs.nixlore.dev>
References: <207453@nixpkgs.nixlore.dev> <207453.patch.bcbedfeefc21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207453#discussion_r1056621719
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/ulogd.nix b/nixos/modules/services/logging/ulogd.nix
> @@ -0,0 +1,48 @@
> [...]
> +let
> +  cfg = config.services.ulogd;
> +  settingsFormat = pkgs.formats.ini { };
> +  settingsFile = settingsFormat.generate "ulogd.conf" cfg.settings;
> +in {
> +  options = {
> +    services.ulogd = {
> +      enable = mkEnableOption (lib.mdDoc ''ulogd'');

`lib.mdDoc "ulogd"`
