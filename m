From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blender: Switch to OpenColorIO 2.x
Date: Sun, 20 Jun 2021 07:44:05 +0000
Message-ID: <127522.rc654893001@nixpkgs.nixlore.dev>
In-Reply-To: <127522.patch.4d367a278361@nixpkgs.nixlore.dev>
References: <127522@nixpkgs.nixlore.dev> <127522.patch.4d367a278361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127522#discussion_r654893001
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencolorio/default.nix b/pkgs/development/libraries/opencolorio/default.nix
> @@ -1,47 +1,28 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "12srvxca51czpfjl0gabpidj9n84mw78ivxy5w75qhq2mmc798sb";
> +    sha256 = "194j9jp5c8ws0fryiz936wyinphnpzwpqnzvw9ryx6rbiwrba487";
>    };
>  
> -  outputs = [ "bin" "out" "dev" ];
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ expat libyamlcpp ilmbase pystring lcms2 python3Packages.pybind11 ];

> Right now, OCIO2 is compiled without GPU rendering support, but it should be possible to expose it as an optional feature if we want to.

Darwin build is broken for me because it detects GLUT in the regular system paths and attempts a build with GPU rendering support. Is there a CMake flag to explicitly disable GPU support?

If you want to work on enabling GPU support instead, the derivation needs `Carbon`, `GLUT` and `Cocoa` on Darwin to build.

```suggestion
  buildInputs = [
    expat libyamlcpp ilmbase pystring lcms2 python3Packages.pybind11
  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
    Carbon GLUT Cocoa
  ];
```

(In `all-packages.nix`, do `inherit (darwin.apple_sdk.frameworks) Carbon GLUT Cocoa;` for opencolorio2)
