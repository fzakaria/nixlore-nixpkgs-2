From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: allow per-vhost SSL config
Date: Wed, 31 Aug 2022 13:37:21 +0000
Message-ID: <181478.rc959597625@nixpkgs.nixlore.dev>
In-Reply-To: <181478.patch.e13ca64db188@nixpkgs.nixlore.dev>
References: <181478@nixpkgs.nixlore.dev> <181478.patch.e13ca64db188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181478#discussion_r959597625
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -180,6 +180,33 @@ with lib;
> [...]
>      };
>  
> +    sslCiphers = mkOption {
> +      type = types.nullOr types.str;
> +      default = null;
> +      example = "ECDHE-ECDSA-AES128-GCM-SHA256:ECDHE-RSA-AES128-GCM-SHA256:ECDHE-ECDSA-AES256-GCM-SHA384:ECDHE-RSA-AES256-GCM-SHA384:ECDHE-ECDSA-CHACHA20-POLY1305:ECDHE-RSA-CHACHA20-POLY1305:DHE-RSA-AES128-GCM-SHA256:DHE-RSA-AES256-GCM-SHA384";
> +      description = lib.mdDoc "Ciphers to choose from when negotiating TLS handshakes.";
> +    };

Shouldn't this rather be a list style? Would that make sense?
