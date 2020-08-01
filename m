From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: add useDane config option
Date: Sat, 01 Aug 2020 17:40:32 +0000
Message-ID: <94270.rc463983638@nixpkgs.nixlore.dev>
In-Reply-To: <94270.rc463958695@nixpkgs.nixlore.dev>
References: <94270@nixpkgs.nixlore.dev> <94270.rc463958695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94270#discussion_r463983638
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -25,6 +25,8 @@ let
>  
>    clientRestrictions = concatStringsSep ", " (clientAccess ++ dnsBl);
>  
> +  smtpTlsSecurityLevel = if cfg.useDane then "dane" else "may";

I would go for `tlsSecurityLevel`.
