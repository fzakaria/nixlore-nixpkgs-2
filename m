From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postfix: Replaced config key by recommendation and introduced usage of system trust store
Date: Fri, 12 Jun 2020 11:35:09 +0000
Message-ID: <90115.rc439366683@nixpkgs.nixlore.dev>
In-Reply-To: <90115.rc439355987@nixpkgs.nixlore.dev>
References: <90115@nixpkgs.nixlore.dev> <90115.rc439355987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90115#discussion_r439366683
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -466,16 +466,17 @@ in
>          ";
>        };
>  
> -      sslCert = mkOption {
> +      tlsTrustedAuthorities = mkOption {

>Since this option is only use to set smtp_tls_CAfile

It's also used to enable enforce tls for outgoing connections in case no ssl certificate was set.

> maybe it would be easier to just call it smtpTlsCAfile in order to have a 1 to 1 mapping with the postfix configuration.

The problem I see that it would introduces a new naming schema. There's no other option with a smtp{,d} prefix.

> We could even mention this postfix variable documentation in the description.

I'll updating the PR tonight referencing the postfix config value.
