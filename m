From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add goeland module
Date: Sun, 20 Nov 2022 23:14:58 +0000
Message-ID: <199755.rc1027371485@nixpkgs.nixlore.dev>
In-Reply-To: <199755.rc1027231841@nixpkgs.nixlore.dev>
References: <199755@nixpkgs.nixlore.dev> <199755.rc1027231841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199755#discussion_r1027371485
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/goeland.nix b/nixos/modules/services/mail/goeland.nix
> @@ -0,0 +1,51 @@
> [...]
> +      default = "12h";
> +      example = "Mon, 00:00:00";
> +      description = mdDoc "How often to run goeland, in systemd time format";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    services.goeland.settings.database = mkDefault "/var/lib/goeland/goeland.db";

tmpfiles.d can be used to create directories that hold data across reboots.
