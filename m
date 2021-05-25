From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: postfix: refactored tls certificate configuration
Date: Tue, 25 May 2021 07:48:51 +0000
Message-ID: <89178.rc638540070@nixpkgs.nixlore.dev>
In-Reply-To: <89178.rc637531217@nixpkgs.nixlore.dev>
References: <89178@nixpkgs.nixlore.dev> <89178.rc637531217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89178#discussion_r638540070
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -466,22 +466,18 @@ in
> [...]
> -      sslCert = mkOption {
> +      clientTlsCAFile = mkOption {
>          type = types.str;
> -        default = "";
> -        description = "SSL certificate to use.";
> +        default = "${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt";
> +        description = "File containing trusted certification authorities (CA) to verify certificates of mailservers contacted for mail delivery.
> +        Defaults to NixOS trusted certification authorities.";

Sure, `defaultText` is nicer.
