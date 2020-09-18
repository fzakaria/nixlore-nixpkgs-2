From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.netaddr: 0.7.19 -> 0.8.0
Date: Fri, 18 Sep 2020 10:07:37 +0000
Message-ID: <98151.rc490842986@nixpkgs.nixlore.dev>
In-Reply-To: <98151.rc490516212@nixpkgs.nixlore.dev>
References: <98151@nixpkgs.nixlore.dev> <98151.rc490516212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98151#discussion_r490842986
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

I updated the homepage to point to the `netaddr/netaddr` GitHub repo, which seems to be the new home.

I'd prefer not to add myself as a maintainer. I don't know much about this package other than it's in my nix-darwin system closure and doesn't build on current macOS without an update.
