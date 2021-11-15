From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceres-solver: 2.0.0 split outputs, build dynamic, default with blas
Date: Mon, 15 Nov 2021 10:27:20 +0000
Message-ID: <139268.rc749189458@nixpkgs.nixlore.dev>
In-Reply-To: <139268.patch.45a92bffbab9@nixpkgs.nixlore.dev>
References: <139268@nixpkgs.nixlore.dev> <139268.patch.45a92bffbab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139268#discussion_r749189458
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ceres-solver/default.nix b/pkgs/development/libraries/ceres-solver/default.nix
> @@ -19,9 +27,22 @@ stdenv.mkDerivation rec {
> [...]
> +
>    nativeBuildInputs = [ cmake ];
>    buildInputs = lib.optional runTests gflags;
> -  propagatedBuildInputs = [ eigen glog ];
> +  propagatedBuildInputs = [ eigen glog ]
> +  ++ lib.optionals withBlas [ blas suitesparse ];
> +
> +  cmakeFlags = [ "-DBUILD_SHARED_LIBS=${if enableStatic then "OFF" else "ON"}" ];

```suggestion
  cmakeFlags = [
    "-DBUILD_SHARED_LIBS=${if enableStatic then "OFF" else "ON"}"
  ];
```
