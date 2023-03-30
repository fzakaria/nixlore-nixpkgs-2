From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kicad(-unstable): bump to latest version, cleanup and fixes
Date: Thu, 30 Mar 2023 10:42:53 +0000
Message-ID: <221099.rc1153072932@nixpkgs.nixlore.dev>
In-Reply-To: <221099.patch.23849267ee0f@nixpkgs.nixlore.dev>
References: <221099@nixpkgs.nixlore.dev> <221099.patch.23849267ee0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221099#discussion_r1153072932
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -97,48 +81,48 @@ stdenv.mkDerivation rec {
> [...]
> -    # RPATH of binary /nix/store/.../bin/... contains a forbidden reference to /build/
> -    "-DCMAKE_SKIP_BUILD_RPATH=ON"
>      "-DKICAD_USE_EGL=ON"
> -    "-DCMAKE_CTEST_ARGUMENTS='--exclude-regex;qa_eeschema'"  # upstream issue 12491
> +    "-DOCC_INCLUDE_DIR=${opencascade-occt}/include/opencascade"
> +  ]
> +  ++ optionals (stable) [
> +    # upstream issue 12491, should be resolved in the next release

can you put a link to it?
