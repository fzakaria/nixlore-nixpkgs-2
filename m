From: "pmenke" <nixos@pmenke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soapysdr: fix CMAKE_INSTALL_LIBDIR for runtime module loading
Date: Wed, 07 Jul 2021 20:34:16 +0000
Message-ID: <129576.patch.a09d45667e9a@nixpkgs.nixlore.dev>
In-Reply-To: <129576@nixpkgs.nixlore.dev>
References: <129576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129576/commits/a09d45667e9a40cbe5e7995db3e792e3234fabbe
X-GitHub-Login: pmenke-de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this sets the `CMAKE_INSTALL_LIBDIR` to `lib` (relative-path)
instead of the default absolute path. this is due to soapysdr
concatenating it with the value of `CMAKE_INSTALL_PREFIX` for
module discovery and which also is an absolute-path, leading
to an invalid "double-absolute" path.
---
 pkgs/applications/radio/soapysdr/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/radio/soapysdr/default.nix b/pkgs/applications/radio/soapysdr/default.nix
index ccd4b8799cef..6970a7fcbdde 100644
--- a/pkgs/applications/radio/soapysdr/default.nix
+++ b/pkgs/applications/radio/soapysdr/default.nix
@@ -32,6 +32,7 @@ in stdenv.mkDerivation {
 
   cmakeFlags = [
     "-DCMAKE_BUILD_TYPE=Release"
+    "-DCMAKE_INSTALL_LIBDIR=lib" # needs relative path due to module path construction at runtime
   ] ++ lib.optional usePython "-DUSE_PYTHON_CONFIG=ON";
 
   postFixup = lib.optionalString (lib.length extraPackages != 0) ''
