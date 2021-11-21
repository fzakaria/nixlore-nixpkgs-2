From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/invoiceplane: Init module and package for InvoicePlane at 1.5.11
Date: Sun, 21 Nov 2021 21:41:28 +0000
Message-ID: <146909.rc753858039@nixpkgs.nixlore.dev>
In-Reply-To: <146909.patch.c9c975853595@nixpkgs.nixlore.dev>
References: <146909@nixpkgs.nixlore.dev> <146909.patch.c9c975853595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146909#discussion_r753858039
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/invoiceplane.nix b/nixos/modules/services/web-apps/invoiceplane.nix
> @@ -0,0 +1,206 @@
> [...]
> +  webserver = config.services.${cfg.webserver};
> +  stateDir = hostName: "/var/lib/invoiceplane/${hostName}";
> +
> +  # Migrate config.services.invoiceplane.<hostName> to config.services.invoiceplane.sites.<hostName>
> +  oldSites = filterAttrs (o: _: o != "sites" && o != "webserver");
> +  migrateOldAttrs = cfg: cfg // { sites = cfg.sites // oldSites cfg; };
> +
> +  pkg = hostName: cfg: pkgs.stdenv.mkDerivation rec {

Is this actually needed?
