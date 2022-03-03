From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polybar: 3.5.7 -> 3.6.0
Date: Thu, 03 Mar 2022 04:04:02 +0000
Message-ID: <162567.patch.99003928445c@nixpkgs.nixlore.dev>
In-Reply-To: <162567@nixpkgs.nixlore.dev>
References: <162567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162567/commits/99003928445c7a5a862227630b64df026b4d342b
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was pretty straightforward. Two interesting things happened:

1. libuv is a new dependency. From https://github.com/polybar/polybar/releases/tag/3.6.0:
   > New dependency: libuv. At least version 1.3 is required.

2. Polybar now attempts to install a config file to
   `/etc/polybar/config.ini`. I don't know what the nix equivalent of
   that would be, so I just turned that setting off with
   `-DBUILD_CONFIG=off`. Here's what happens with that setting still
   enabled:

    ```
    $ nix-build
    ...
    -- Install configuration: "Release"
    -- Installing: /etc/polybar/config.ini
    CMake Error at cmake_install.cmake:54 (file):
    file INSTALL cannot copy file
    "/tmp/nix-build-polybar-3.6.0.drv-0/source/doc/config.ini" to
    "/etc/polybar/config.ini": Permission denied.

    make: *** [Makefile:100: install] Error 1
    error: builder for '/nix/store/gli9yhqd62i53jlsgw6hfz5p6qv6wvcp-polybar-3.6.0.drv' failed with exit code 2;
         last 10 log lines:
         > Install the project...
         > -- Install configuration: "Release"
         > -- Installing: /etc/polybar/config.ini
         > CMake Error at cmake_install.cmake:54 (file):
         >   file INSTALL cannot copy file
         >   "/tmp/nix-build-polybar-3.6.0.drv-0/source/doc/config.ini" to
         >   "/etc/polybar/config.ini": Permission denied.
         >
         >
         > make: *** [Makefile:100: install] Error 1
         For full logs, run 'nix log /nix/store/gli9yhqd62i53jlsgw6hfz5p6qv6wvcp-polybar-3.6.0.drv'.
    ```
---
 pkgs/applications/misc/polybar/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/polybar/default.nix b/pkgs/applications/misc/polybar/default.nix
index 3660b0d7e0b1..077c02b04da8 100644
--- a/pkgs/applications/misc/polybar/default.nix
+++ b/pkgs/applications/misc/polybar/default.nix
@@ -10,6 +10,7 @@
 , python3
 , python3Packages # sphinx-build
 , lib
+, libuv
 , stdenv
 , xcbproto
 , xcbutil
@@ -43,21 +44,24 @@
 
 stdenv.mkDerivation rec {
   pname = "polybar";
-  version = "3.5.7";
+  version = "3.6.0";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = version;
-    sha256 = "sha256-h12VW3IY4do4cKz2Fd/QgVTBk+zJO+qXuRUCQUyO/x0=";
+    sha256 = "sha256-CgMXCo5YpnvuBNWSKZ8QdCcEb5bhnWx1DWBDy6fE1KI=";
     fetchSubmodules = true;
   };
 
+  cmakeFlags = ["-DBUILD_CONFIG=off"];
+
   nativeBuildInputs = [
     cmake
     pkg-config
     python3Packages.sphinx
     removeReferencesTo
+    libuv
   ] ++ lib.optional (i3Support || i3GapsSupport) makeWrapper;
 
   buildInputs = [
