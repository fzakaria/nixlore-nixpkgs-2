From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.netaddr: 0.7.19 -> 0.8.0
Date: Sat, 19 Sep 2020 03:43:37 +0000
Message-ID: <98151.rc491264197@nixpkgs.nixlore.dev>
In-Reply-To: <98151.rc490516212@nixpkgs.nixlore.dev>
References: <98151@nixpkgs.nixlore.dev> <98151.rc490516212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98151#discussion_r491264197
X-GitHub-Login: thefloweringash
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

> I generally prefer to point the homepage to what would make the most sense for users, not maintainers

Seems reasonable to me, I wasn’t aware of this convention but I do see a number of usages in the python part of nixpkgs. Updated to have the recommended `homepage` and `downloadPage`
