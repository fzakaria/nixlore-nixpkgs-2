From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: postfix: refactored tls certificate configuration
Date: Tue, 25 May 2021 03:01:28 +0000
Message-ID: <89178.rc638418931@nixpkgs.nixlore.dev>
In-Reply-To: <89178.rc637531217@nixpkgs.nixlore.dev>
References: <89178@nixpkgs.nixlore.dev> <89178.rc637531217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89178#discussion_r638418931
X-GitHub-Login: deviant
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

How does the default render? If it's `(build of cacert-3.36)/etc/ssl/certs/ca-bundle.crt` or `/nix/store/732wsyyfia0l69nj5n1046gg35azjqnq-nss-cacert-3.63/etc/ssl/certs/ca-bundle.crt`, then `defaultText` might be in order.
