From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] folly: 2019.11.11.00 -> 2020.09.28.00, fix build
Date: Mon, 21 Dec 2020 14:21:00 +0000
Message-ID: <99133.rc546731748@nixpkgs.nixlore.dev>
In-Reply-To: <99133.rc546716803@nixpkgs.nixlore.dev>
References: <99133@nixpkgs.nixlore.dev> <99133.rc546716803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99133#discussion_r546731748
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/folly/default.nix b/pkgs/development/libraries/folly/default.nix
> @@ -23,8 +42,16 @@ stdenv.mkDerivation rec {
> [...]
> +    jemalloc
> +    libunwind
> +    fmt
>    ];
>  
> +  cmakeFlags = [ "-DBUILD_SHARED_LIBS=ON" ];
> +
>    enableParallelBuilding = true;

Really? Here's a comparison of the build products with and without that line:
```
@@ -778,9 +778,9 @@
     │       ├── folly-config.cmake
     │       ├── folly-targets.cmake
     │       └── folly-targets-release.cmake
-    ├── libfolly.a
-    ├── libfollybenchmark.a
-    ├── libfolly_test_util.a
+    ├── libfollybenchmark.so
+    ├── libfolly.so
+    ├── libfolly_test_util.so
     └── pkgconfig
         └── libfolly.pc

```
