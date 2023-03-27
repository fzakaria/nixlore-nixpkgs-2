From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nginxQuic: 3be953161026 -> 0af598651e33
Date: Mon, 27 Mar 2023 23:12:15 +0000
Message-ID: <207248.rc1149872191@nixpkgs.nixlore.dev>
In-Reply-To: <207248.patch.77d6fd36cfd5@nixpkgs.nixlore.dev>
References: <207248@nixpkgs.nixlore.dev> <207248.patch.77d6fd36cfd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207248#discussion_r1149872191
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -199,13 +199,43 @@ with lib;
> [...]
> +      type = types.bool;
> +      default = false;
> +      description = lib.mdDoc ''
> +        Whether to enable HTTP/0.9 protocol negotiation used in QUIC interoperability tests.
> +        This requires using `pkgs.nginxQuic` package
> +        which can be achieved by setting `services.nginx.package = pkgs.nginxQuic;`
> +        and activate the QUIC transport protocol
> +        `services.nginx.virtualHosts.<name>.quic = true;`.

We can assert that
