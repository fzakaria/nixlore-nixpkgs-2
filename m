From: "Dan Callahan" <dan.callahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exiv2: Patch cmake files to correctly locate libs
Date: Mon, 10 Aug 2020 20:56:48 +0000
Message-ID: <95112.patch.b05b35426848@nixpkgs.nixlore.dev>
In-Reply-To: <95112@nixpkgs.nixlore.dev>
References: <95112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95112/commits/b05b35426848c59cd00298a89bfbd58b97c6cd72
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exiv2's .so and .a files are placed in the default output, but the cmake
file looks for them in the dev output. This causes build failures in at
least once case (#77581).

This patch takes the same approach as #33953, which solved a similar
issue in the clang derivation.

The two outputs in question (.out and .dev) looks like this:

    /nix/store/...-exiv2-0.27.2
    |-- bin
    |   `-- exiv2
    `-- lib
        |-- libexiv2-xmp.a
        |-- libexiv2.so -> libexiv2.so.27
        |-- libexiv2.so.0.27.2
        `-- libexiv2.so.27 -> libexiv2.so.0.27.2

    /nix/store/...exiv2-0.27.2-dev
    |-- include
    |   `-- exiv2
    |       |-- *.h
    |       `-- *.hpp
    |-- lib
    |   |-- cmake
    |   |   `-- exiv2
    |   |       |-- exiv2Config-release.cmake
    |   |       |-- exiv2Config.cmake
    |   |       `-- exiv2ConfigVersion.cmake
    |   `-- pkgconfig
    |       `-- exiv2.pc
    `-- nix-support
        `-- propagated-build-inputs
---
 pkgs/development/libraries/exiv2/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/exiv2/default.nix b/pkgs/development/libraries/exiv2/default.nix
index 8a6dfd1983ef..eda15df66952 100644
--- a/pkgs/development/libraries/exiv2/default.nix
+++ b/pkgs/development/libraries/exiv2/default.nix
@@ -106,6 +106,10 @@ stdenv.mkDerivation rec {
       rm *
       mv .exiv2 exiv2
     )
+
+    # Tell cmake to look in the default output to find exiv2's .so and .a files
+    substituteInPlace $out/lib/cmake/exiv2/exiv2Config-release.cmake \
+          --replace "\''${_IMPORT_PREFIX}/lib/libexiv2" "$out/lib/libexiv2"
   '';
 
   enableParallelBuilding = true;
