From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/invoiceplane: Init module and package for InvoicePlane at 1.5.11
Date: Thu, 16 Dec 2021 14:13:46 +0000
Message-ID: <146909.rc770574146@nixpkgs.nixlore.dev>
In-Reply-To: <146909.rc760637164@nixpkgs.nixlore.dev>
References: <146909@nixpkgs.nixlore.dev> <146909.rc760637164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146909#discussion_r770574146
X-GitHub-Login: onny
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

Thanks thats a good point!
