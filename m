From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311: enable windows cross-compilation, make win-dll-hook link to distant dependancies
Date: Wed, 06 Sep 2023 23:14:14 +0000
Message-ID: <227818.rc1317918595@nixpkgs.nixlore.dev>
In-Reply-To: <227818.patch.a02761d722dd@nixpkgs.nixlore.dev>
References: <227818@nixpkgs.nixlore.dev> <227818.patch.a02761d722dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227818#discussion_r1317918595
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -295,9 +308,19 @@ in with passthru; stdenv.mkDerivation {
> [...]
>      ./loongarch-support.patch
> -  ];
> +  ] ++ optionals (stdenv.hostPlatform.isMinGW) (let
> +    # https://src.fedoraproject.org/rpms/mingw-python3
> +    mingw-patch = fetchgit {
> +      name = "mingw-python-patches";
> +      url = "https://src.fedoraproject.org/rpms/mingw-python3.git";
> +      rev = "45c45833ab9e5480ad0ae00778a05ebf35812ed4"; # for python 3.11.5 at the time of writing.

I updated the rev to python 3.11.5 even though the patch files haven't changed.
