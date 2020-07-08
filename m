From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/jitsi-meet: init
Date: Wed, 08 Jul 2020 19:49:33 +0000
Message-ID: <92468.rc451787391@nixpkgs.nixlore.dev>
In-Reply-To: <92468.patch.1a5f3d133db2@nixpkgs.nixlore.dev>
References: <92468@nixpkgs.nixlore.dev> <92468.patch.1a5f3d133db2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92468#discussion_r451787391
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jicofo.nix b/nixos/modules/services/networking/jicofo.nix
> @@ -0,0 +1,152 @@
> [...]
> +        RestrictSUIDSGID = true;
> +      };
> +    };
> +
> +    environment.etc."jitsi/jicofo/sip-communicator.properties".source =
> +      pkgs.writeText "sip-communicator.properties" (
> +        concatStringsSep "\n" (mapAttrsToList (k: v: "${k}=${v}") cfg.config)
> +      );

AFAICS you should be able to use `lib.generators.toKeyValue` here.
