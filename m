From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Teleport SSH/PKI Cluster Module: Init
Date: Mon, 21 Jun 2021 13:30:18 +0000
Message-ID: <93836.rc655377544@nixpkgs.nixlore.dev>
In-Reply-To: <93836.patch.19ba970732e3@nixpkgs.nixlore.dev>
References: <93836@nixpkgs.nixlore.dev> <93836.patch.19ba970732e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93836#discussion_r655377544
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/teleport.nix b/nixos/modules/services/networking/teleport.nix
> @@ -0,0 +1,234 @@
> [...]
> +  config = mkIf cfg.enable {
> +    systemd.services.teleport = {
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = "${pkgs.teleport}/bin/teleport start ${cmdlineArgs}";
> +        ExecReload = "/run/current-system/sw/bin/kill -HUP $MAINPID";

`${pkgs.coreutils}/bin/kill` maybe? 😉
