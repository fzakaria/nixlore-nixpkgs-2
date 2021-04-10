From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: make sslCertificate and sslCertificateKey nullable
Date: Sat, 10 Apr 2021 15:23:04 +0000
Message-ID: <119039.rc611057673@nixpkgs.nixlore.dev>
In-Reply-To: <119039.rc611049353@nixpkgs.nixlore.dev>
References: <119039@nixpkgs.nixlore.dev> <119039.rc611049353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119039#discussion_r611057673
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -119,13 +119,15 @@ with lib;
>      };
>  
>      sslCertificate = mkOption {
> -      type = types.path;
> +      type = types.nullOr types.path;
> +      default = null;
>        example = "/var/host.cert";
>        description = "Path to server SSL certificate.";

> This can be nulled to remove the option which is required for ssl_reject_handshake.
