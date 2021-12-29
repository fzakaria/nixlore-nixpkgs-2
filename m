From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmbootstrap: 1.39.2 > 1.40.0
Date: Wed, 29 Dec 2021 18:58:39 +0000
Message-ID: <151547.rc776457563@nixpkgs.nixlore.dev>
In-Reply-To: <151547.patch.043543d59459@nixpkgs.nixlore.dev>
References: <151547@nixpkgs.nixlore.dev> <151547.patch.043543d59459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151547#discussion_r776457563
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pmbootstrap/default.nix b/pkgs/tools/misc/pmbootstrap/default.nix
> @@ -1,26 +1,26 @@
> [...]
> -    sha256 = "0mrhgi5y3jwd922cmm2niy9ia0g8p6bsqjjxg523yandshpa3683";
> +    sha256 = "sha256-2yyHAHoIlwHX2+LbwwK7AGrBDZlfkhtCcKAKHdJMBdQ=";
>    };
>  
>    pmb_test = "${repo}/test";
>  
> -  checkInputs = [ pytestCheckHook git openssl ps ];
> +  checkInputs = [ pytestCheckHook git openssl ps sudo ];

sudo is most likely not working as intended here. It has no suid bit in the nix store.
