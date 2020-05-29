From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: postfix: refactored tls certificate configuration
Date: Fri, 29 May 2020 19:19:26 +0000
Message-ID: <89178.rc432686608@nixpkgs.nixlore.dev>
In-Reply-To: <89178.patch.a27789287831@nixpkgs.nixlore.dev>
References: <89178@nixpkgs.nixlore.dev> <89178.patch.a27789287831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89178#discussion_r432686608
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -466,22 +466,17 @@ in
> [...]
>  
> -      sslCert = mkOption {
> +      clientTlsCAFile = mkOption {
>          type = types.str;
> -        default = "";
> -        description = "SSL certificate to use.";
> +        default = "${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt";
> +        description = "File containing trusted certification authorities (CA) to verify certificates of mailservers contacted for mail delivery.";

It would be nice to precise the default value in the description.
