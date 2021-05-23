From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: postfix: refactored tls certificate configuration
Date: Sun, 23 May 2021 11:31:15 +0000
Message-ID: <89178.rc637531384@nixpkgs.nixlore.dev>
In-Reply-To: <89178.patch.a27789287831@nixpkgs.nixlore.dev>
References: <89178@nixpkgs.nixlore.dev> <89178.patch.a27789287831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89178#discussion_r637531384
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -466,22 +466,18 @@ in
> [...]
> -        type = types.str;
> -        default = "";
> -        description = "SSL key to use.";
> +      tlsChainFiles = mkOption {
> +        type = types.nullOr (types.listOf types.str);
> +        default = null;
> +        description = "List of one or more PEM files, each holding one or more private keys directly followed by a corresponding certificate chain.
> +        Each key must appear immediately before the corresponding certificate, optionally followed by additional issuer certificates that complete the certificate chain for that key.";

```suggestion
        description = ''
          List of one or more PEM files, each holding one or more private keys directly followed by a corresponding certificate chain.
          Each key must appear immediately before the corresponding certificate, optionally followed by additional issuer certificates that complete the certificate chain for that key.
        '';
        example = [ "/var/lib/acme/example.com/key.pem" "/var/lib/acme/example.com/cert.pem" ];
```
