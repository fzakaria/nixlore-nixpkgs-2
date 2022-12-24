From: "leeola" <leeola@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetype: add brotli
Date: Sat, 24 Dec 2022 16:57:57 +0000
Message-ID: <207284.rc1056851905@nixpkgs.nixlore.dev>
In-Reply-To: <207284.rc1055826113@nixpkgs.nixlore.dev>
References: <207284@nixpkgs.nixlore.dev> <207284.rc1055826113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207284#discussion_r1056851905
X-GitHub-Login: leeola
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/freetype/default.nix b/pkgs/development/libraries/freetype/default.nix
> @@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-R2byAVfMTPDNKS+Av5F/ktHEObJDrDAY3r9rkUDEGn8=";
>    };
>  
> -  propagatedBuildInputs = [ zlib bzip2 libpng ]; # needed when linking against freetype
> +  propagatedBuildInputs = [ zlib bzip2 brotli libpng ]; # needed when linking against freetype

Not sure it's necessary, but i'm out of my element here. I got Blender 3.4 working in my repo (a couple weeks ago, on release) by just changing `nativeBuildInputs`.. not sure if it propagates? Eg, from my config:

```
          freetype_brotli = prev.freetype.overrideAttrs (old: rec {
            nativeBuildInputs = old.nativeBuildInputs ++ [ prev.brotli ];
          });
          
          blender_latest = (prev.blender.overrideAttrs (old: rec {
            pname = "blender";
            version = "3.4.0";
            src = prev.fetchurl {
              url = "https://download.blender.org/source/${pname}-${version}.tar.xz";
              sha256 = "sha256-KdBpOcUQ43NHEboW8nqtzMbtVRzhRq6eN6zUosohNJo=";
            };               
            nativeBuildInputs = old.nativeBuildInputs ++ [ prev.libepoxy freetype_brotli ];
          })).override {
            cudaSupport = true;
          };
```
