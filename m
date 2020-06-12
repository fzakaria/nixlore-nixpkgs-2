From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postfix: Replaced config key by recommendation and introduced usage of system trust store
Date: Fri, 12 Jun 2020 11:08:17 +0000
Message-ID: <90115.rc439355987@nixpkgs.nixlore.dev>
In-Reply-To: <90115.patch.632104e5a462@nixpkgs.nixlore.dev>
References: <90115@nixpkgs.nixlore.dev> <90115.patch.632104e5a462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90115#discussion_r439355987
X-GitHub-Login: nlewo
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

Since this option is only use to set `smtp_tls_CAfile`, maybe it would be easier to just call it `smtpTlsCAfile` in order to have a 1 to 1 mapping with the postfix configuration. We could even mention this postfix variable documentation in the description.
