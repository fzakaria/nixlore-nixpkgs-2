From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blender: Switch to OpenColorIO 2.x
Date: Sun, 20 Jun 2021 16:20:37 +0000
Message-ID: <127522.rc654957831@nixpkgs.nixlore.dev>
In-Reply-To: <127522.patch.a1d1b7e2849b@nixpkgs.nixlore.dev>
References: <127522@nixpkgs.nixlore.dev> <127522.patch.a1d1b7e2849b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127522#discussion_r654957831
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencolorio/1.x.nix b/pkgs/development/libraries/opencolorio/1.x.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  cmakeFlags = [
> +    "-DUSE_EXTERNAL_LCMS=ON"
> +    "-DUSE_EXTERNAL_TINYXML=ON"
> +    # External libyamlcpp 0.6.* not compatible: https://github.com/imageworks/OpenColorIO/issues/517
> +    "-DUSE_EXTERNAL_YAML=OFF"
> +  ] ++ optional stdenv.isDarwin "-DOCIO_USE_BOOST_PTR=ON"
> +    ++ optional (!stdenv.hostPlatform.isi686 && !stdenv.hostPlatform.isx86_64) "-DOCIO_USE_SSE=OFF";

```suggestion
  ] ++ lib.optional stdenv.isDarwin "-DOCIO_USE_BOOST_PTR=ON"
    ++ lib.optional (!stdenv.hostPlatform.isi686 && !stdenv.hostPlatform.isx86_64) "-DOCIO_USE_SSE=OFF";
```
