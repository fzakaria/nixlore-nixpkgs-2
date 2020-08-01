From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: add useDane config option
Date: Sat, 01 Aug 2020 12:43:29 +0000
Message-ID: <94270.rc463958695@nixpkgs.nixlore.dev>
In-Reply-To: <94270.patch.a45f1453eb44@nixpkgs.nixlore.dev>
References: <94270@nixpkgs.nixlore.dev> <94270.patch.a45f1453eb44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94270#discussion_r463958695
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -25,6 +25,8 @@ let
>  
>    clientRestrictions = concatStringsSep ", " (clientAccess ++ dnsBl);
>  
> +  smtpTlsSecurityLevel = if cfg.useDane then "dane" else "may";

I don't have a better name, but this value is used for `smtp_tls_security_level` and `smtpd_tls_security_level`. Maybe `computedTlsSecurityLevel` or only `tlsSecurityLevel`?
