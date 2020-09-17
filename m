From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.netaddr: 0.7.19 -> 0.8.0
Date: Thu, 17 Sep 2020 19:39:55 +0000
Message-ID: <98151.rc490516212@nixpkgs.nixlore.dev>
In-Reply-To: <98151.patch.b1c7cd4e5775@nixpkgs.nixlore.dev>
References: <98151@nixpkgs.nixlore.dev> <98151.patch.b1c7cd4e5775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98151#discussion_r490516212
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netaddr/default.nix b/pkgs/development/python-modules/netaddr/default.nix
> @@ -4,33 +4,22 @@
> [...]
> -      sha256 = "0s1cdn9v5alpviabhcjmzc0m2pnpq9dh2fnnk2x96dnry1pshg39";
> -    })
> -  ];
> +  checkInputs = [ glibcLocales pytest ]
> +    ++ stdenv.lib.optionals (pythonOlder "3.7") [ importlib-resources ] ;
>  
>    meta = with stdenv.lib; {
>      homepage = "https://github.com/drkjam/netaddr/";

```suggestion
    homepage = "https://netaddr.readthedocs.io/en/latest/";
    changelog = "https://netaddr.readthedocs.io/en/latest/changes.html";
```
That github repo is out of date.

Would you consider adding yourself as maintainer as well, since this package doesn't have a maintainer?
