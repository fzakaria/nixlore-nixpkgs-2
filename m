From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openssl_legacy: init and use
Date: Mon, 21 Nov 2022 19:14:04 +0000
Message-ID: <202126.rc1028431458@nixpkgs.nixlore.dev>
In-Reply-To: <202126.patch.1996190b651a@nixpkgs.nixlore.dev>
References: <202126@nixpkgs.nixlore.dev> <202126.patch.1996190b651a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202126#discussion_r1028431458
X-GitHub-Login: SuperSandro2000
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

```suggestion
    '' + lib.optionalString (conf != null) ''
      cat ${conf} > $etc/etc/ssl/openssl.cnf
    '';
```
Normally not a big fan of this but shouldn't this cut down the amount of rebuilds?
