From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Thu, 21 Jan 2021 21:45:29 +0000
Message-ID: <109561.rc562217578@nixpkgs.nixlore.dev>
In-Reply-To: <109561.patch.ff43bbe53e37@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.patch.ff43bbe53e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r562217578
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-dendrite.nix b/nixos/modules/services/misc/matrix-dendrite.nix
> @@ -0,0 +1,179 @@
> [...]
> +    httpsPort = lib.mkOption {
> +      type = lib.types.nullOr lib.types.port;
> +      default = null;
> +      description = ''
> +        The port to listen for HTTPS requests on.
> +      '';
> +    };
> +    tls_cert = lib.mkOption {

NixOS options should use camelCase when possible, so `tlsCert` instead. Similar for `tls_key` and `generate_private_key`.

Note that the `settings` options shouldn't be changed since they're converted to the config file directly.
