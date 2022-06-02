From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv4: disable hdf5 for cross-compilation
Date: Thu, 02 Jun 2022 20:19:58 +0000
Message-ID: <175987.rc888380446@nixpkgs.nixlore.dev>
In-Reply-To: <175987.patch.aa9f72b92b6b@nixpkgs.nixlore.dev>
References: <175987@nixpkgs.nixlore.dev> <175987.patch.aa9f72b92b6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175987#discussion_r888380446
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -245,8 +245,9 @@ stdenv.mkDerivation {
>    '';
>  
>    buildInputs =
> -    [ zlib pcre hdf5 boost gflags protobuf ]
> +    [ zlib pcre boost gflags protobuf ]
>      ++ lib.optional enablePython pythonPackages.python
> +    ++ lib.optional (stdenv.buildPlatform == stdenv.hostPlatform) hdf5

How does that affect cross compilation? Are we missing a strictDeps here?
