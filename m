From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencl-headers: 2021.06.30 -> 2022.05.18
Date: Tue, 26 Jul 2022 08:28:55 +0000
Message-ID: <182909.rc929676479@nixpkgs.nixlore.dev>
In-Reply-To: <182909.rc929669117@nixpkgs.nixlore.dev>
References: <182909@nixpkgs.nixlore.dev> <182909.rc929669117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182909#discussion_r929676479
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencl-headers/default.nix b/pkgs/development/libraries/opencl-headers/default.nix
> @@ -1,21 +1,24 @@
> [...]
> -  installPhase = ''
> -    mkdir -p $out/include/CL
> -    cp CL/* $out/include/CL
> -  '';
> +  nativeBuildInputs = [ cmake ];
> +
> +  patches = [
> +    ./fix-cmakelists-darwin.patch

The patch does three things:

- Fixes the `ln` flags
- Fixes the headers installation path for those Darwin-only commands (from `${CMAKE_INSTALL_PREFIX}/${CMAKE_INSTALL_INCLUDEDIR}` to `${CMAKE_INSTALL_FULL_INCLUDEDIR}`
- ~~And I think are linking `CL` from the source directory as `${CMAKE_INSTALL_FULL_INCLUDEDIR}/OpenCL` so I patched it too~~. No, the end result is the same.

So even if I use your patch, I still need the custom patch for the other ~~two points~~ point.
