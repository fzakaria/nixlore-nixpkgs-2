From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] abseil-cpp: remove cxx standard flag
Date: Sun, 31 Oct 2021 20:17:35 +0000
Message-ID: <143967.rc739870973@nixpkgs.nixlore.dev>
In-Reply-To: <143967.patch.f506ecdca92d@nixpkgs.nixlore.dev>
References: <143967@nixpkgs.nixlore.dev> <143967.patch.f506ecdca92d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143967#discussion_r739870973
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/abseil-cpp/default.nix b/pkgs/development/libraries/abseil-cpp/default.nix
> @@ -21,8 +28,9 @@ stdenv.mkDerivation rec {
>    ];
>  
>    cmakeFlags = [
> -    "-DCMAKE_CXX_STANDARD=17"
>      "-DBUILD_SHARED_LIBS=${if static then "OFF" else "ON"}"
> +  ] ++ lib.optionals (cxxStandard != null) [
> +    "-DCMAKE_CXX_STANDARD=${toString cxxStandard}"

```suggestion
    "-DCMAKE_CXX_STANDARD=${cxxStandard}"
```
