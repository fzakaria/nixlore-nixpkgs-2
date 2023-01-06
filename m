From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/goeland: init
Date: Fri, 06 Jan 2023 21:37:07 +0000
Message-ID: <206099.rc1063822290@nixpkgs.nixlore.dev>
In-Reply-To: <206099.rc1062739535@nixpkgs.nixlore.dev>
References: <206099@nixpkgs.nixlore.dev> <206099.rc1062739535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206099#discussion_r1063822290
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/goeland.nix b/nixos/modules/services/mail/goeland.nix
> @@ -0,0 +1,58 @@
> [...]
> +      type = types.path;
> +      default = "/var/lib/goeland";
> +      description = mdDoc "Directory where the goeland database will reside if using the `unseen` filter";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.tmpfiles.rules = [ "d ${cfg.databaseDirectory} 0750 goeland goeland -" ];

Well, I think having a default value for it does make things easier for the end user. If we remove the option but keep the default value, users will have to look through the code to find out a directory has been set for them by default.
