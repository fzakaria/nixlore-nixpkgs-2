From: "Corentin Rondier" <contact@rondier.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Apply low-hanging suggestions from code review
Date: Mon, 02 Jan 2023 18:19:21 +0000
Message-ID: <208787.patch.bfba10f13c7e@nixpkgs.nixlore.dev>
In-Reply-To: <208787@nixpkgs.nixlore.dev>
References: <208787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208787/commits/bfba10f13c7eb47fb0571f6a3af751cee4e9d46a
X-GitHub-Login: COLAMAroro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changes sha256 format
- Change BoehmGC comment to be less verbose
- Change brackets location for `meta`
- Specify in `meta` that the platforms are unix only

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/compilers/vlang/default.nix | 25 ++++++++------------
 1 file changed, 10 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/compilers/vlang/default.nix b/pkgs/development/compilers/vlang/default.nix
index 20cbec02d8b3..8de42f0cf7e7 100644
--- a/pkgs/development/compilers/vlang/default.nix
+++ b/pkgs/development/compilers/vlang/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
     owner = "vlang";
     repo = "v";
     rev = version;
-    sha256 = "G/8SF0g/YY0kmDdVSTzuI5ksrrwaFuhxZILIIGRdbyw=";
+    sha256 = "sha256-baHN9m2vrjPH0cIf7WoHcH5JH1HUFNpabQklY0jjKgQ=";
   };
 
   # Required for bootstrap.
@@ -53,11 +53,7 @@ stdenv.mkDerivation rec {
     export CFLAGS="-I${staticBoehmgc.dev}/include"
     export LDFLAGS="-L${staticBoehmgc}/lib"
 
-    # Monkeypatch the source code like an animal to use BoehmGC static files,
-    # instead of the "thirdparty" one.
-    # We should replace "#flag @VEXEROOT/thirdparty/tcc/lib/libgc.a"
-    # to "#flag ${staticBoehmgc}/lib/libgc.a"
-    # in file vlib/builtin/builtin_d_gcboehm.c.v
+    # patch the code to use our static compiled BoehmGC
     sed -i "s|@VEXEROOT/thirdparty/tcc/lib/libgc.a|${staticBoehmgc}/lib/libgc.a|" vlib/builtin/builtin_d_gcboehm.c.v
   '';
 
@@ -115,13 +111,12 @@ stdenv.mkDerivation rec {
     - `freetype`
     If you want to build web apps (using `net.http` or `net.websocket`) you will need `openssl`.
   */
-  meta = with lib;
-    {
-      homepage = "https://vlang.io/";
-      description = "Simple, fast, safe, compiled language for developing maintainable software";
-      license = licenses.mit;
-      maintainers = with maintainers; [ Madouura ];
-      mainProgram = "v";
-      platforms = platforms.all;
-    };
+  meta = with lib; {
+    homepage = "https://vlang.io/";
+    description = "Simple, fast, safe, compiled language for developing maintainable software";
+    license = licenses.mit;
+    maintainers = with maintainers; [ Madouura ];
+    mainProgram = "v";
+    platforms = platforms.unix;
+  };
 }
