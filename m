From: "kvtb" <76634406+kvtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] haxePackages.hashlink: init at 1.11
Date: Fri, 27 Aug 2021 10:42:55 +0000
Message-ID: <135894.patch.3b86ad48f99c@nixpkgs.nixlore.dev>
In-Reply-To: <135894@nixpkgs.nixlore.dev>
References: <135894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135894/commits/3b86ad48f99c38d4edc0e9b45c49feef4e653186
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/haxe/default.nix       | 38 ++++++++++++++++++++----
 pkgs/top-level/haxe-packages.nix | 51 ++++++++++++++++++++++++++++++++
 2 files changed, 83 insertions(+), 6 deletions(-)

diff --git a/pkgs/test/haxe/default.nix b/pkgs/test/haxe/default.nix
index 3ae7a6ed8002..bb9827707aa0 100644
--- a/pkgs/test/haxe/default.nix
+++ b/pkgs/test/haxe/default.nix
@@ -29,6 +29,17 @@ let
       doInstallCheck = true;
       installCheckPhase = "haxe run.hxml";
     };
+
+    neko-bytecode = stdenv.mkDerivation {
+      pname = "haxe-example-neko-bytecode";
+      inherit (haxePackages.haxe) version;
+      inherit src;
+      nativeBuildInputs = [ haxePackages.haxe neko ];
+      buildPhase = "haxe build-executable.hxml";
+      installPhase = "install -Dm444 -t ${placeholder "out"} dist/neko/build.n";
+      doInstallCheck = true;
+      installCheckPhase = "neko ${placeholder "out"}/build.n";
+    };
     neko-exe = stdenv.mkDerivation {
       pname = "haxe-example-neko-exe";
       inherit (haxePackages.haxe) version;
@@ -39,16 +50,31 @@ let
       doInstallCheck = true;
       installCheckPhase = "${placeholder "out"}/build";
     };
-    neko-n = stdenv.mkDerivation {
-      pname = "haxe-example-neko-n";
+
+    hashlink-bytecode = stdenv.mkDerivation {
+      pname = "haxe-example-hashlink-bytecode";
       inherit (haxePackages.haxe) version;
       inherit src;
-      nativeBuildInputs = [ haxePackages.haxe neko ];
-      buildPhase = "haxe build-executable.hxml";
-      installPhase = "install -Dm444 -t ${placeholder "out"} dist/neko/build.n";
+      nativeBuildInputs = [ haxePackages.haxe haxePackages.hashlink ];
+      buildPhase = "haxe -hl Main.hl -cp src -main Main";
+      installPhase = "install -Dm444 -t ${placeholder "out"} Main.hl";
       doInstallCheck = true;
-      installCheckPhase = "neko ${placeholder "out"}/build.n";
+      installCheckPhase = "hl ${placeholder "out"}/Main.hl";
     };
+    hashlink-exe = stdenv.mkDerivation {
+      pname = "haxe-example-hashlink-exe";
+      inherit (haxePackages.haxe) version;
+      inherit src;
+      nativeBuildInputs = [ haxePackages.haxe haxePackages.hashlink ];
+      buildPhase = ''
+        haxe -hl src/_main.c -cp src -main Main
+        gcc -Wall -O3 -Isrc -lhl -o hlc src/_main.c
+      '';
+      installPhase = "install -D -t ${placeholder "out"} hlc";
+      doInstallCheck = true;
+      installCheckPhase = "${placeholder "out"}/hlc";
+    };
+
     js = stdenv.mkDerivation {
       pname = "haxe-example-js";
       inherit (haxePackages.haxe) version;
diff --git a/pkgs/top-level/haxe-packages.nix b/pkgs/top-level/haxe-packages.nix
index 7f4f2764e11b..41cc6eeb41ef 100644
--- a/pkgs/top-level/haxe-packages.nix
+++ b/pkgs/top-level/haxe-packages.nix
@@ -111,5 +111,56 @@ let
         description = "Extern definitions for node.js ${version}";
       };
     };
+
+    hashlink = stdenv.mkDerivation rec {
+      pname = "hashlink";
+      version = "1.11";
+      src = fetchFromGitHub {
+        owner = "HaxeFoundation";
+        repo = pname;
+        rev = version;
+        sha256 = "1bgx8pr062xsy81ygbakm3v033d68dqqx0dgfs0dczdqy8q0039k";
+      };
+      nativeBuildInputs = [ haxe ];
+      buildInputs = [ libuv zlib libpng SDL2 libvorbis libjpeg mesa_glu openal mbedtls ];
+      postBuild = ''
+        (cd other/haxelib; haxe --neko run.n Run.hx)
+      '';
+      doCheck = true;
+      checkPhase = ''
+        ( # simulate `haxelib dev hashlink other/haxelib`
+          devrepo=$(mktemp -d)
+          mkdir -p                    "$devrepo/hashlink"
+          echo $(pwd)/other/haxelib > "$devrepo/hashlink/.dev"
+          export HAXELIB_PATH="$HAXELIB_PATH:$devrepo"
+          haxelib list
+
+          # Run bytecode
+          haxe -hl hello.hl -cp other/tests -main HelloWorld -D interp
+          ./hl hello.hl
+
+          # Generate C-code
+          haxe -hl src/_main.c -cp other/tests -main HelloWorld
+          make hlc
+          ./hlc
+        )
+      '';
+      installPhase = ''
+        install  -Dm755 -t ${placeholder "out"}/bin                                     hl
+        install  -Dm755 -t ${placeholder "out"}/lib                                     libhl.so *.hdll
+
+        # install hashlink support lib
+        install  -Dm444 -t ${placeholder "out"}/lib/haxe/hashlink/${withCommas "0.1.0"} other/haxelib/haxelib.json other/haxelib/run.n other/haxelib/Run.hx
+        echo "0.1.0" >     ${placeholder "out"}/lib/haxe/hashlink/.current
+
+        # install files to include in generated C-code
+        cp -r "$src/src" ${placeholder "out"}/include
+      '';
+      meta = {
+        description = "Virtual machine for Haxe";
+        platforms = lib.platforms.linux;
+      };
+    };
+
   };
 in self
