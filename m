From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init vikunja package and module
Date: Sat, 26 Jun 2021 13:23:21 +0000
Message-ID: <126531.rc659167630@nixpkgs.nixlore.dev>
In-Reply-To: <126531.patch.08ea63831aba@nixpkgs.nixlore.dev>
References: <126531@nixpkgs.nixlore.dev> <126531.patch.08ea63831aba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126531#discussion_r659167630
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/vikunja.nix b/nixos/modules/services/web-apps/vikunja.nix
> @@ -0,0 +1,167 @@
> [...]
> +
> +    services.nginx.virtualHosts."${cfg.frontendHostname}" = mkIf cfg.setupNginx {
> +      locations = {
> +        "/" = {
> +          root = cfg.package-frontend;
> +          tryFiles = "try_files $uri $uri/ /";
> +        };
> +        "~* ^/(api|dav|\.well-known)/" = {

The `\` needs to be escaped – Nix interprets `\.` as `.`.
