From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/garage: init
Date: Sun, 23 Oct 2022 16:44:19 +0000
Message-ID: <190181.rc1002737814@nixpkgs.nixlore.dev>
In-Reply-To: <190181.rc998134281@nixpkgs.nixlore.dev>
References: <190181@nixpkgs.nixlore.dev> <190181.rc998134281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190181#discussion_r1002737814
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/garage.nix b/nixos/modules/services/web-servers/garage.nix
> @@ -0,0 +1,84 @@
> [...]
> +        StateDirectory = mkIf (hasPrefix "/var/lib/garage" cfg.settings.data_dir && hasPrefix "/var/lib/garage" cfg.settings.metadata_dir) "garage";
> +        DynamicUser = lib.mkDefault true;
> +        ProtectHome = true;
> +        NoNewPrivileges = true;
> +      };
> +      environment = {
> +        RUST_LOG = lib.mkDefault "garage=${cfg.logLevel}";
> +        RUST_BACKTRACE = lib.mkDefault "1";

Addressed
