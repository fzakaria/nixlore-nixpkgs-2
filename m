From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/goeland: init
Date: Mon, 16 Jan 2023 15:31:19 +0000
Message-ID: <206099.rc1071368297@nixpkgs.nixlore.dev>
In-Reply-To: <206099.rc1071296607@nixpkgs.nixlore.dev>
References: <206099@nixpkgs.nixlore.dev> <206099.rc1071296607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206099#discussion_r1071368297
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/goeland.nix b/nixos/modules/services/mail/goeland.nix
> @@ -0,0 +1,59 @@
> [...]
> +      type = types.str;
> +      default = "12h";
> +      example = "Mon, 00:00:00";
> +      description = mdDoc "How often to run goeland, in systemd time format";
> +    };
> +    databaseDirectory = mkOption {
> +      type = types.path;
> +      default = "/var/lib/goeland";

It shouldn't break the service, it will just create a non-used /var/lib/goeland which won't be the directory used by goeland to store the database.
Here's my reasoning here: https://github.com/NixOS/nixpkgs/pull/206099#discussion_r1063493234
