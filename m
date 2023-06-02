From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slskd: init module
Date: Fri, 02 Jun 2023 09:24:27 +0000
Message-ID: <233648.rc1214139140@nixpkgs.nixlore.dev>
In-Reply-To: <233648.patch.4240e77d5290@nixpkgs.nixlore.dev>
References: <233648@nixpkgs.nixlore.dev> <233648.patch.4240e77d5290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233648#discussion_r1214139140
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/slskd.nix b/nixos/modules/services/web-apps/slskd.nix
> @@ -0,0 +1,202 @@
> [...]
> +    };
> +  };
> +
> +  config = let
> +    cfg = config.services.slskd;
> +
> +    confWithoutNullValues = (lib.filterAttrs (key: value: value != null) cfg.settings);
> +    updatedConf = confWithoutNullValues; # { web.url_base = cfg.nginx.contextPath; } // confWithoutNullValues;

What is that comment about?
