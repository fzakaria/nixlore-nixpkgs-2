From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] Fix broken CMake-generated pkg-config files
Date: Fri, 03 Jun 2022 18:14:46 +0000
Message-ID: <172150.rc889217742@nixpkgs.nixlore.dev>
In-Reply-To: <172150.rc877014100@nixpkgs.nixlore.dev>
References: <172150@nixpkgs.nixlore.dev> <172150.rc877014100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172150#discussion_r889217742
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/prometheus-cpp/default.nix b/pkgs/development/libraries/prometheus-cpp/default.nix
> @@ -32,6 +32,19 @@ stdenv.mkDerivation rec {
> [...]
> +      --replace '$'{exec_prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@ \
> +      --replace '$'{prefix}/@CMAKE_INSTALL_INCLUDEDIR@ @CMAKE_INSTALL_FULL_INCLUDEDIR@
> +    substituteInPlace cmake/prometheus-cpp-pull.pc.in \
> +      --replace '$'{exec_prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@ \
> +      --replace '$'{prefix}/@CMAKE_INSTALL_INCLUDEDIR@ @CMAKE_INSTALL_FULL_INCLUDEDIR@
> +    substituteInPlace cmake/prometheus-cpp-push.pc.in \
> +      --replace '$'{exec_prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@ \
> +      --replace '$'{prefix}/@CMAKE_INSTALL_INCLUDEDIR@ @CMAKE_INSTALL_FULL_INCLUDEDIR@

Switched to upstream fix in https://github.com/NixOS/nixpkgs/pull/172150/commits/248292d15172034ab28b03b0d2e685848960323c + https://github.com/NixOS/nixpkgs/pull/172150/commits/3688d1b4397e1b25c26bae4368810d533a779d6c, so should be fine now.
