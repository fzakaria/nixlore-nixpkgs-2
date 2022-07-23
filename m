From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/74] Fix broken CMake-generated pkg-config files
Date: Sat, 23 Jul 2022 05:31:45 +0000
Message-ID: <181875.rc928081164@nixpkgs.nixlore.dev>
In-Reply-To: <181875.rc928079674@nixpkgs.nixlore.dev>
References: <181875@nixpkgs.nixlore.dev> <181875.rc928079674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181875#discussion_r928081164
X-GitHub-Login: alexshpilkin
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

No, that wasn’t it. This is more clever than I would like, but it has a purpose: there are two levels of escaping here, from Nix when it’s generating the script and from Bash when it’s executing it. That is to say, the file we’re patching contains the literal string `${exec_prefix}/@CMAKE_INSTALL_LIBDIR@` in it—the `${...}` is not shell syntax, it is pkg-config syntax. If you wanted to do this with standard Nix escaping as you suggest, you would end up with `\''${exec_prefix}` or `'''${exec_prefix}'`, which is less subtle but even harder to parse I think.

(This is when .in files are being patched; take care that in some cases, CMake sources are being patched instead—so the interpolation is passing through Nix, Bash, and CMake on the way to the pkg-config file—and the CMake file being patched is already escaping the variable reference in one of a couple ways I’ve seen.)

If you see a clearer way, go for it, but the change you’re suggesting here wouldn’t work.
