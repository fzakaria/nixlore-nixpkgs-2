From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uchardet: disable check on i686
Date: Mon, 25 Jan 2021 12:03:42 +0000
Message-ID: <110737.rc563671735@nixpkgs.nixlore.dev>
In-Reply-To: <110737.patch.19803eba36f8@nixpkgs.nixlore.dev>
References: <110737@nixpkgs.nixlore.dev> <110737.patch.19803eba36f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110737#discussion_r563671735
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libuchardet/default.nix b/pkgs/development/libraries/libuchardet/default.nix
> @@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
>      "-DCMAKE_SKIP_BUILD_RPATH=OFF" # for tests
>    ];
>  
> -  doCheck = true;
> +  doCheck = !stdenv.isi686;

```suggestion
  # The following tests FAILED:
  #      29 - fi:iso-8859-1 (Failed)
  #      37 - ga:iso-8859-1 (Failed)
  #     106 - th:tis-620 (Failed)
  # Errors while running CTest
  # make: *** [Makefile:127: test] Error 8
  doCheck = !stdenv.isi686;
```

A bit long but at least we know what failed. Does an upstream issue exist for this? Maybe we should link it or create one if it does not.
