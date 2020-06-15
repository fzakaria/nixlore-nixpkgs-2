From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postfix: Replaced config key by recommendation and introduced usage of system trust store
Date: Mon, 15 Jun 2020 20:56:13 +0000
Message-ID: <90115.rc440441876@nixpkgs.nixlore.dev>
In-Reply-To: <90115.patch.632104e5a462@nixpkgs.nixlore.dev>
References: <90115@nixpkgs.nixlore.dev> <90115.patch.632104e5a462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90115#discussion_r440441876
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -466,16 +466,18 @@ in
> [...]
> -      sslCert = mkOption {
> +      tlsTrustedAuthorities = mkOption {
>          type = types.str;
> -        default = "";
> -        description = "SSL certificate to use.";
> +        default = "${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt";
> +        description = ''
> +          File containing trusted certification authorities (CA) to verify certificates of mailservers contacted for mail delivery. This basically sets smtp_tls_CAfile and enables opportunistic tls. Defaults to NixOS trusted certification authorities.

```suggestion
          File containing trusted certification authorities (CA) to verify certificates of mailservers contacted for mail delivery. This basically sets smtp_tls_CAfile and enables opportunistic tls. Defaults to Nixpkgs trusted certification authorities.
```
