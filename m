From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openssl_legacy: init and use
Date: Mon, 21 Nov 2022 19:23:49 +0000
Message-ID: <202126.rc1028438937@nixpkgs.nixlore.dev>
In-Reply-To: <202126.rc1028431458@nixpkgs.nixlore.dev>
References: <202126@nixpkgs.nixlore.dev> <202126.rc1028431458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202126#discussion_r1028438937
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -192,6 +194,8 @@ let
>        rm -r $etc/etc/ssl/misc
>  
>        rmdir $etc/etc/ssl/{certs,private}
> +
> +      ${lib.optionalString (conf != null) "cat ${conf} > $etc/etc/ssl/openssl.cnf"}
>      '';

Probably, but I'd guess not significantly, since this PR changes `openldap` and `python3`.
