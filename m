From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/garage: init
Date: Tue, 18 Oct 2022 17:53:47 +0000
Message-ID: <190181.rc998547923@nixpkgs.nixlore.dev>
In-Reply-To: <190181.rc998134281@nixpkgs.nixlore.dev>
References: <190181@nixpkgs.nixlore.dev> <190181.rc998134281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190181#discussion_r998547923
X-GitHub-Login: SuperSandro2000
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

It should probably be described somewhere in config so that people know about it.
