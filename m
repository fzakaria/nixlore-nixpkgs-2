From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Teleport SSH/PKI Cluster Module: Init
Date: Sun, 26 Jul 2020 21:08:49 +0000
Message-ID: <93836.rc460573701@nixpkgs.nixlore.dev>
In-Reply-To: <93836.patch.19ba970732e3@nixpkgs.nixlore.dev>
References: <93836@nixpkgs.nixlore.dev> <93836.patch.19ba970732e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93836#discussion_r460573701
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/teleport.nix b/nixos/modules/services/networking/teleport.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +    config = mkIf cfg.enable {
> +      systemd.services.teleport = {
> +        wantedBy = [ "multi-user.target" ];
> +        after    = [ "network.target" ];
> +        serviceConfig = {
> +          User = "root";
> +          ExecStart = ''${pkgs.teleport}/bin/teleport start ${cmdlineArgs}'';

You can stick to `"` here. There also isn't much benefit to `cmdlineArgs` in a `let`, you could just include directly here.
