From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/invoiceplane: Init module and package for InvoicePlane at 1.5.11
Date: Wed, 01 Dec 2021 23:01:59 +0000
Message-ID: <146909.rc760637164@nixpkgs.nixlore.dev>
In-Reply-To: <146909.patch.c9c975853595@nixpkgs.nixlore.dev>
References: <146909@nixpkgs.nixlore.dev> <146909.patch.c9c975853595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146909#discussion_r760637164
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/invoiceplane.nix b/nixos/modules/services/web-apps/invoiceplane.nix
> @@ -0,0 +1,246 @@
> [...]
> +  invoiceplane-config = hostName: cfg: pkgs.writeText "ipconfig.php" ''
> +    IP_URL=http://${hostName}
> +    ENABLE_DEBUG=false
> +    DISABLE_SETUP=false
> +    REMOVE_INDEXPHP=false
> +    DB_HOSTNAME=${cfg.database.host}
> +    DB_USERNAME=${cfg.database.user}
> +    DB_PASSWORD=${if cfg.database.passwordFile == null then "" else "file_get_contents(${cfg.database.passwordFile})"}

`file_get_contents` adds whitespace that you may need to trim. See https://github.com/NixOS/nixpkgs/pull/144250 as an example.
