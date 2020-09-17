From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.netaddr: 0.7.19 -> 0.8.0
Date: Thu, 17 Sep 2020 19:36:31 +0000
Message-ID: <98151.rc490513914@nixpkgs.nixlore.dev>
In-Reply-To: <98151.patch.b1c7cd4e5775@nixpkgs.nixlore.dev>
References: <98151@nixpkgs.nixlore.dev> <98151.patch.b1c7cd4e5775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98151#discussion_r490513914
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netaddr/default.nix b/pkgs/development/python-modules/netaddr/default.nix
> @@ -4,33 +4,22 @@
> [...]
> -  patches = [
> -    (fetchpatch {
> -      url = "https://github.com/drkjam/netaddr/commit/2ab73f10be7069c9412e853d2d0caf29bd624012.patch";
> -      sha256 = "0s1cdn9v5alpviabhcjmzc0m2pnpq9dh2fnnk2x96dnry1pshg39";
> -    })
> -  ];
> +  checkInputs = [ glibcLocales pytest ]
> +    ++ stdenv.lib.optionals (pythonOlder "3.7") [ importlib-resources ] ;

I think this should be a ``propagatedBuildInput`` b/c It's used in the main package.
https://github.com/netaddr/netaddr/blob/ebbaf8b30ef6b6c2a2845bb1cf99f334db6d8700/netaddr/compat.py
