From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/74] Fix broken CMake-generated pkg-config files
Date: Sat, 23 Jul 2022 05:13:01 +0000
Message-ID: <181875.rc928079674@nixpkgs.nixlore.dev>
In-Reply-To: <181875.patch.9d05c944628c@nixpkgs.nixlore.dev>
References: <181875@nixpkgs.nixlore.dev> <181875.patch.9d05c944628c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181875#discussion_r928079674
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/soapysdr/default.nix b/pkgs/applications/radio/soapysdr/default.nix
> @@ -35,6 +35,13 @@ in stdenv.mkDerivation {
>      "-DCMAKE_BUILD_TYPE=Release"
>    ] ++ lib.optional usePython "-DUSE_PYTHON_CONFIG=ON";
>  
> +  # https://github.com/pothosware/SoapySDR/issues/352
> +  postPatch = ''
> +    substituteInPlace lib/SoapySDR.in.pc \
> +      --replace '$'{exec_prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@ \

@alexshpilkin

`''${something}` is the proper way to escape `${`

Please confirm If that is what you were trying to do then I'll change them all to that
