From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: make sslCertificate and sslCertificateKey nullable
Date: Sat, 10 Apr 2021 14:13:44 +0000
Message-ID: <119039.rc611049970@nixpkgs.nixlore.dev>
In-Reply-To: <119039.rc611049353@nixpkgs.nixlore.dev>
References: <119039@nixpkgs.nixlore.dev> <119039.rc611049353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119039#discussion_r611049970
X-GitHub-Login: ncfavier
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

Should I also update the descriptions for `root`, `globalRedirect`, `basicAuthFile`... ?

I don't understand why the description should mention what the type already says. It's not like the behaviour when the option is null is surprising.
