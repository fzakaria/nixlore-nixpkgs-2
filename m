From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/monado: init
Date: Sun, 23 Jul 2023 17:40:39 +0000
Message-ID: <245005.rc1271486815@nixpkgs.nixlore.dev>
In-Reply-To: <245005.rc1271483083@nixpkgs.nixlore.dev>
References: <245005@nixpkgs.nixlore.dev> <245005.rc1271483083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245005#discussion_r1271486815
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/monado.nix b/nixos/modules/services/hardware/monado.nix
> @@ -0,0 +1,71 @@
> [...]
> +  inherit (lib.modules) mkIf;
> +  inherit (lib.options) mkEnableOption mkPackageOption;
> +
> +  cfg = config.services.monado;
> +in
> +{
> +  options.services.monado = {
> +    enable = mkEnableOption "monado";

Monado is intended to be socket activated. So enabling this will only enable the monado socket which will start monado once a client connects to it.
