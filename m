From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/goeland: init
Date: Tue, 17 Jan 2023 01:13:55 +0000
Message-ID: <206099.rc1071659160@nixpkgs.nixlore.dev>
In-Reply-To: <206099.patch.dbbb062d479e@nixpkgs.nixlore.dev>
References: <206099@nixpkgs.nixlore.dev> <206099.patch.dbbb062d479e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206099#discussion_r1071659160
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/goeland.nix b/nixos/modules/services/mail/goeland.nix
> @@ -0,0 +1,59 @@
> [...]
> +      default = "12h";
> +      example = "Mon, 00:00:00";
> +      description = mdDoc "How often to run goeland, in systemd time format";
> +    };
> +    databaseDirectory = mkOption {
> +      type = types.path;
> +      default = "/var/lib/goeland";
> +      description = mdDoc "Directory where the goeland database will reside if using the `unseen` filter";

How about a description like this:

> The data directory for goeland.
> If left as the default value this directory will automatically be created before the goeland server starts, otherwise you are responsible for ensuring the directory exists with appropriate ownership and permissions.
