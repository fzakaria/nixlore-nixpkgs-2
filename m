From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/invoiceplane: Init module and package for InvoicePlane at 1.5.11
Date: Sun, 21 Nov 2021 21:34:42 +0000
Message-ID: <146909.rc753857285@nixpkgs.nixlore.dev>
In-Reply-To: <146909.patch.c9c975853595@nixpkgs.nixlore.dev>
References: <146909@nixpkgs.nixlore.dev> <146909.patch.c9c975853595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146909#discussion_r753857285
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/invoiceplane.nix b/nixos/modules/services/web-apps/invoiceplane.nix
> @@ -0,0 +1,206 @@
> [...]
> +
> +  (mkIf (cfg.webserver == "caddy") {
> +    services.caddy = {
> +      enable = true;
> +      virtualHosts = mapAttrs' (hostName: cfg: (
> +        nameValuePair "http://${hostName}" {
> +          extraConfig = ''
> +            root    * /${pkg hostName cfg}/share/invoiceplane

Any interest in expanding the `services.caddy.virtualHosts` option to include a few more things? Like `root`, etc...

As someone who has zero `caddy` experience but interested in eventually learning I would appreciate this :smile:
