From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zwave-js: module init, zwave-js-server: init at 1.33.0
Date: Sat, 13 May 2023 22:18:01 +0000
Message-ID: <230380.rc1193046226@nixpkgs.nixlore.dev>
In-Reply-To: <230380.rc1186735170@nixpkgs.nixlore.dev>
References: <230380@nixpkgs.nixlore.dev> <230380.rc1186735170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230380#discussion_r1193046226
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/zwave-js-server.nix b/nixos/modules/services/home-automation/zwave-js-server.nix
> @@ -0,0 +1,139 @@
> [...]
> +in {
> +
> +  options.services.zwave-js-server = {
> +    enable = mkEnableOption (mdDoc "Start the zwave-js-server on boot");
> +
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.nodePackages."@zwave-js/server";

This worked fairly well (apart from the node-js module for some reason declaring dependencies it needs as dev dependencies!), thanks.
