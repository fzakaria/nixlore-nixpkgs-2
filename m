From: "farcaller" <farcaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/goeland: init
Date: Fri, 06 Jan 2023 14:49:11 +0000
Message-ID: <206099.rc1063496400@nixpkgs.nixlore.dev>
In-Reply-To: <206099.rc1062739535@nixpkgs.nixlore.dev>
References: <206099@nixpkgs.nixlore.dev> <206099.rc1062739535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206099#discussion_r1063496400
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

It is a reasonable simplification, but I went through the [StateDirectory](https://sourcegraph.com/search?patternType=standard&q=context%3Aglobal+repo%3A%5Egithub%5C.com%2FNixOS%2Fnixpkgs%24+StateDirectory&sm=1&sq=repo%3A%5Egithub%5C.com%2FNixOS%2Fnixpkgs%24) usage in nixpkgs and it seems that the overwhelming majority of packages doesn't allow to configure the state directory at all. Do you think that option would be useful for end users?
