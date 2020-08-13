From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: add useDane config option
Date: Thu, 13 Aug 2020 01:21:20 +0000
Message-ID: <94270.rc469640245@nixpkgs.nixlore.dev>
In-Reply-To: <94270.rc463958695@nixpkgs.nixlore.dev>
References: <94270@nixpkgs.nixlore.dev> <94270.rc463958695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94270#discussion_r469640245
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -25,6 +25,8 @@ let
>  
>    clientRestrictions = concatStringsSep ", " (clientAccess ++ dnsBl);
>  
> +  smtpTlsSecurityLevel = if cfg.useDane then "dane" else "may";

Oh geeze -- I totally missed that little `d` hiding in there!

I checked the manual, and it turns out that `"dane"` is not a valid value for the `smtpd_...` option, only the `smtp_...` option.  So, I've just left the former to always be `"may"`.
