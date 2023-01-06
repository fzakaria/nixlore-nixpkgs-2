From: "farcaller" <farcaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/goeland: init
Date: Fri, 06 Jan 2023 09:48:07 +0000
Message-ID: <206099.rc1063285779@nixpkgs.nixlore.dev>
In-Reply-To: <206099.rc1062739535@nixpkgs.nixlore.dev>
References: <206099@nixpkgs.nixlore.dev> <206099.rc1062739535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206099#discussion_r1063285779
X-GitHub-Login: farcaller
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

I think it's reasonable to see if the user wants the defaults. If the databaseDirectory points to /var/lib, you let systemd manage it (and set the permissions). If the user sets it to a custom path, I'd expect the user to own the ownership decisions too (i.e. you don't try to chown it then): what if I want a custom group access for it or have it 0777 for whatever weird reason?
