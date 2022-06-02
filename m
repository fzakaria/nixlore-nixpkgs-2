From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv4: disable hdf5 for cross-compilation
Date: Thu, 02 Jun 2022 20:47:51 +0000
Message-ID: <175987.rc888400600@nixpkgs.nixlore.dev>
In-Reply-To: <175987.rc888380446@nixpkgs.nixlore.dev>
References: <175987@nixpkgs.nixlore.dev> <175987.rc888380446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175987#discussion_r888400600
X-GitHub-Login: Mindavi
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

hdf5 doesn't cross-compile properly and last time I looked into it I couldn't figure out how to make it behave. So I decided to disable it (when cross-compiling), since it didn't seem _that_ important for opencv.
