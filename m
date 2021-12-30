From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmbootstrap: 1.39.2 > 1.40.0
Date: Thu, 30 Dec 2021 10:44:21 +0000
Message-ID: <151547.rc776670734@nixpkgs.nixlore.dev>
In-Reply-To: <151547.rc776457563@nixpkgs.nixlore.dev>
References: <151547@nixpkgs.nixlore.dev> <151547.rc776457563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151547#discussion_r776670734
X-GitHub-Login: onny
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

If I drop `sudo` the test will produce a lot of errors :( 
```
============================= test session starts ==============================
platform linux -- Python 3.9.6, pytest-6.2.5, py-1.10.0, pluggy-1.0.0
rootdir: /build/pmbootstrap-1.40.0
collected 0 items / 41 errors   
```
Otherwise it will run fine considering the list of disabled tests
