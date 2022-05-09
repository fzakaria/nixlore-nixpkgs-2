From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xxHash: Build with cmake and allow all platforms
Date: Mon, 09 May 2022 15:11:09 +0000
Message-ID: <163279.rc868124814@nixpkgs.nixlore.dev>
In-Reply-To: <163279.patch.1cd975de311d@nixpkgs.nixlore.dev>
References: <163279@nixpkgs.nixlore.dev> <163279.patch.1cd975de311d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163279#discussion_r868124814
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xxHash/default.nix b/pkgs/development/libraries/xxHash/default.nix
> @@ -11,22 +11,17 @@ stdenv.mkDerivation rec {
> [...]
>    # it's fixed.
>    dontGzipMan = true;
>  
> +  nativeBuildInputs = [ cmake ];
> +
> +  cmakeDir = "../cmake_unofficial";
> +
> +  cmakeFlags = [ "-DXXHASH_BUILD_XXHSUM=${if buildXXHSum then "ON" else "OFF"}" "-DBUILD_SHARED_LIBS=${if buildSharedLibs then "ON" else "OFF"}" ];

```suggestion
  cmakeFlags = [
    "-DXXHASH_BUILD_XXHSUM=${if buildXXHSum then "ON" else "OFF"}"
    "-DBUILD_SHARED_LIBS=${if buildSharedLibs then "ON" else "OFF"}"
  ];
```
