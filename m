From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] foot: 1.5.1 -> 1.5.4
Date: Thu, 10 Dec 2020 09:57:09 +0000
Message-ID: <106529.patch.a6781eb87e24@nixpkgs.nixlore.dev>
In-Reply-To: <106529@nixpkgs.nixlore.dev>
References: <106529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106529/commits/a6781eb87e248b2c3faa40851706a2202bdca16b
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/terminal-emulators/foot/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/foot/default.nix b/pkgs/applications/terminal-emulators/foot/default.nix
index 3d95f7c5772d..ec8e75036fbe 100644
--- a/pkgs/applications/terminal-emulators/foot/default.nix
+++ b/pkgs/applications/terminal-emulators/foot/default.nix
@@ -5,12 +5,12 @@
 
 stdenv.mkDerivation rec {
   pname = "foot";
-  version = "1.5.1";
+  version = "1.5.4";
 
   src = fetchgit {
     url = "https://codeberg.org/dnkl/foot.git";
     rev = version;
-    sha256 = "sha256-GAk2qkrgCNILJOeRcn1NT4t3w+R6WFTZ1goOhBEwKwc=";
+    sha256 = "0y6xfsldz5lwy6kp5dy9s27pnii7n5zj754wglvz9d9fp5lkl6id";
   };
 
   nativeBuildInputs = [
@@ -23,13 +23,14 @@ stdenv.mkDerivation rec {
   # recommended build flags for foot as per INSTALL.md
   # https://codeberg.org/dnkl/foot/src/branch/master/INSTALL.md#user-content-release-build
   preConfigure = ''
-    export CFLAGS+="-O3 -fno-plt"
+    export CFLAGS+=" -O3 -fno-plt"
   '';
 
   mesonFlags = [ "--buildtype=release" "-Db_lto=true" ];
 
   meta = with stdenv.lib; {
     homepage = "https://codeberg.org/dnkl/foot/";
+    changelog = "https://codeberg.org/dnkl/foot/releases/tag/${version}";
     description = "A fast, lightweight and minimalistic Wayland terminal emulator";
     license = licenses.mit;
     maintainers = [ maintainers.sternenseemann ];
