From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rippled: 1.4.0 -> 1.5.0
Date: Sun, 05 Jul 2020 23:03:51 +0000
Message-ID: <92308.rc449928335@nixpkgs.nixlore.dev>
In-Reply-To: <92308.patch.8eee3478aed0@nixpkgs.nixlore.dev>
References: <92308@nixpkgs.nixlore.dev> <92308.patch.8eee3478aed0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92308#discussion_r449928335
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/rippled/default.nix b/pkgs/servers/rippled/default.nix
> @@ -60,84 +82,71 @@ let
> [...]
>  
>    hardeningDisable = ["format"];
> -  cmakeFlags = [
> -    "-Dstatic=OFF"
> -    "-DBOOST_LIBRARYDIR=${boost.out}/lib"
> -    "-DBOOST_INCLUDEDIR=${boost.dev}/include"
> -  ];
> +  cmakeFlags = ["-Dstatic=OFF" "-DBoost_NO_BOOST_CMAKE=ON" "-DCMAKE_BUILD_TYPE=Release"];

cmake hook already adds `CMAKE_BUILD_TYPE`
```suggestion
  cmakeFlags = ["-Dstatic=OFF" "-DBoost_NO_BOOST_CMAKE=ON" ];
```
