From: "kvtb" <76634406+kvtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] haxe: update, add tests
Date: Fri, 27 Aug 2021 10:42:51 +0000
Message-ID: <135894.patch.986d375024da@nixpkgs.nixlore.dev>
In-Reply-To: <135894@nixpkgs.nixlore.dev>
References: <135894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135894/commits/986d375024dab73a126f8d8959fef7ba3ebe6e18
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/haxe/default.nix |   8 +-
 pkgs/test/default.nix                       |   2 +
 pkgs/test/haxe/default.nix                  | 172 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |   8 +-
 pkgs/top-level/haxe-packages.nix            |  50 +++---
 5 files changed, 203 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/test/haxe/default.nix

diff --git a/pkgs/development/compilers/haxe/default.nix b/pkgs/development/compilers/haxe/default.nix
index d5277899892e..89afd1bc8275 100644
--- a/pkgs/development/compilers/haxe/default.nix
+++ b/pkgs/development/compilers/haxe/default.nix
@@ -131,8 +131,8 @@ in {
     '';
   };
   haxe_3_4 = generic {
-    version = "3.4.6";
-    sha256 = "1myc4b8fwp0f9vky17wv45n34a583f5sjvajsc93f5gm1wanp4if";
+    version = "3.4.7";
+    sha256 = "1pwi66bskfr0nr6l326d171b4xb7xvasahlq5y3rwd36k5hpf19b";
     prePatch = ''
       ${defaultPatch}
       sed -i -re 's!(let +prefix_path += +).*( +in)!\1"'"$out/"'"\2!' src/main.ml
@@ -147,7 +147,7 @@ in {
     sha256 = "0rns6d28qzkbai6yyws08yzbyvxfn848nj0fsji7chdi0y7pzzj0";
   };
   haxe_4_2 = generic {
-    version = "4.2.1";
-    sha256 = "sha256-0j6M21dh8DB1gC/bPYNJrVuDbJyqQbP+61ItO5RBUcA=";
+    version = "4.2.3";
+    sha256 = "0i46xdxgaigd0m60p4i8j178qhv2lp9033v08k87947619h0q9xz";
   };
 }
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index ebf732839cea..820bf2b5d184 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -55,4 +55,6 @@ with pkgs;
   trivial-overriding = callPackage ../build-support/trivial-builders/test-overriding.nix {};
 
   writers = callPackage ../build-support/writers/test.nix {};
+
+  haxe = callPackage ./haxe { };
 }
diff --git a/pkgs/test/haxe/default.nix b/pkgs/test/haxe/default.nix
new file mode 100644
index 000000000000..05f894216d07
--- /dev/null
+++ b/pkgs/test/haxe/default.nix
@@ -0,0 +1,172 @@
+{ lib, stdenv, fetchFromGitHub
+, neko
+, nodejs
+, llvmPackages_13
+, python2, python3
+, lua52Packages, lua53Packages, luajitPackages
+, php74, php80
+, jre8, jdk11
+, mono4, mono5, mono6
+, haxe41Packages, haxe42Packages
+}:
+
+let
+  generic = { haxePackages }:
+    let
+      src = fetchFromGitHub {
+        owner = "lukaskj";
+        repo = "haxe-example";
+        rev = "8158623a0918d7f5ea2a8dd3e0e5bb16f91c4e48";
+        sha256 = "02qkfnh7cwsqan52ajvipgng2k0mfk13059k6g0mvxdhd96k40h9";
+      };
+    in {
+      run = stdenv.mkDerivation {
+        pname = "haxe-example-run";
+        inherit (haxePackages.haxe) version;
+        inherit src;
+        nativeBuildInputs = [ haxePackages.haxe ];
+        doInstallCheck = true;
+        installCheckPhase = "haxe run.hxml";
+      };
+      neko-exe = stdenv.mkDerivation {
+        pname = "haxe-example-neko-exe";
+        inherit (haxePackages.haxe) version;
+        inherit src;
+        nativeBuildInputs = [ haxePackages.haxe neko ];
+        buildPhase = "haxe build-executable.hxml";
+        installPhase = "install -D -t ${placeholder "out"} dist/neko/build";
+        doInstallCheck = true;
+        installCheckPhase = "${placeholder "out"}/build";
+      };
+      neko-n = stdenv.mkDerivation {
+        pname = "haxe-example-neko-n";
+        inherit (haxePackages.haxe) version;
+        inherit src;
+        nativeBuildInputs = [ haxePackages.haxe neko ];
+        buildPhase = "haxe build-executable.hxml";
+        installPhase = "install -Dm444 -t ${placeholder "out"} dist/neko/build.n";
+        doInstallCheck = true;
+        installCheckPhase = "neko ${placeholder "out"}/build.n";
+      };
+      js = stdenv.mkDerivation {
+        pname = "haxe-example-js";
+        inherit (haxePackages.haxe) version;
+        inherit src;
+        postPatch = ''substituteInPlace src/Main.hx --replace 'Sys.systemName()' '"Sys.systemName()"' '';  # https://github.com/lukaskj/haxe-example/issues/1
+        nativeBuildInputs = [ haxePackages.haxe haxePackages.hxnodejs_12 ];
+        buildPhase = "haxe build-js.hxml";
+        installPhase = "install -Dm444 -t ${placeholder "out"} dist/build.js";
+        doInstallCheck = true;
+        installCheckInputs = [ nodejs ];
+        installCheckPhase = "node ${placeholder "out"}/build.js";
+      };
+    } // (
+      lib.mapAttrs (name: {python}:
+        stdenv.mkDerivation {
+          pname = "haxe-example-${name}";
+          inherit (haxePackages.haxe) version;
+          inherit src;
+          nativeBuildInputs = [ haxePackages.haxe ];
+          buildPhase = "haxe build-python.hxml";
+          installPhase = "install -Dm444 -t ${placeholder "out"} dist/build.py";
+          doInstallCheck = true;
+          installCheckInputs = [ python ];
+          installCheckPhase = "python ${placeholder "out"}/build.py";
+          meta.broken = haxePackages.haxe.version == "4.2.3"; # the loop never ends
+        })
+      {
+        python2 = { python = python2; };
+        python3 = { python = python3; };
+      }
+    ) // (
+      lib.mapAttrs (name: {stdenv}:
+        stdenv.mkDerivation {
+          pname = "haxe-example-${name}";
+          inherit (haxePackages.haxe) version;
+          inherit src;
+          nativeBuildInputs = [ haxePackages.haxe haxePackages.hxcpp ];
+          buildPhase = "haxe build-cpp.hxml";
+          installPhase = "install -Dt ${placeholder "out"} dist/cpp/Main";
+          doInstallCheck = true;
+          installCheckPhase = "${placeholder "out"}/Main";
+        })
+      {
+        cpp   = { stdenv = stdenv; };
+        clang = { stdenv = llvmPackages_13.stdenv; };
+      }
+    ) // (
+      lib.mapAttrs (name: {php}:
+        stdenv.mkDerivation {
+          pname = "haxe-example-${name}";
+          inherit (haxePackages.haxe) version;
+          inherit src;
+          nativeBuildInputs = [ haxePackages.haxe ];
+          buildPhase = "haxe build-php.hxml";
+          installPhase = "cp -r dist/php ${placeholder "out"}";
+          doInstallCheck = true;
+          installCheckInputs = [ php ];
+          installCheckPhase = "php ${placeholder "out"}/index.php";
+        })
+      {
+        php74 = { php = php74; };
+        php80 = { php = php80; };
+      }
+   ) // (
+      lib.mapAttrs (name: {luaPackages}:
+        stdenv.mkDerivation {
+          pname = "haxe-example-${name}";
+          inherit (haxePackages.haxe) version;
+          inherit src;
+          nativeBuildInputs = [ haxePackages.haxe ];
+          buildPhase = "haxe build-lua.hxml";
+          installPhase = "install -Dm444 -t ${placeholder "out"} dist/build.lua";
+          doInstallCheck = true;
+          installCheckInputs = [ luaPackages.lua luaPackages.luautf8 ];
+          installCheckPhase = "lua ${placeholder "out"}/build.lua";
+        })
+      {
+        lua52  = { luaPackages = lua52Packages;  };
+        lua53  = { luaPackages = lua53Packages;  };
+        luajit = { luaPackages = luajitPackages; };
+      }
+   ) // (
+      lib.mapAttrs (name: {jre}:
+        stdenv.mkDerivation {
+          pname = "haxe-example-${name}";
+          inherit (haxePackages.haxe) version;
+          inherit src;
+          nativeBuildInputs = [ haxePackages.haxe haxePackages.hxjava ];
+          buildPhase = "haxe build-java.hxml";
+          installPhase = "install -Dm444 -t ${placeholder "out"} dist/java/Main.jar";
+          doInstallCheck = true;
+          installCheckInputs = [ jre ];
+          installCheckPhase = "java -jar ${placeholder "out"}/Main.jar";
+        })
+      {
+        java8  = { jre = jre8;  };
+        java11 = { jre = jdk11; };
+      }
+   ) // (
+      lib.mapAttrs (name: {mono}:
+        stdenv.mkDerivation {
+          pname = "haxe-example-${name}";
+          inherit (haxePackages.haxe) version;
+          inherit src;
+          nativeBuildInputs = [ haxePackages.haxe haxePackages.hxcs ];
+          buildPhase = "haxe build-cs.hxml";
+          installPhase = "install -Dm444 -t ${placeholder "out"} dist/cs/bin/Main.exe";
+          doInstallCheck = true;
+          installCheckInputs = [ mono ];
+          installCheckPhase = "mono ${placeholder "out"}/Main.exe";
+        })
+      {
+        mono4  = { mono = mono4; };
+        mono5  = { mono = mono5; };
+        mono6  = { mono = mono6; };
+      }
+    );
+
+in {
+  haxe-example_4_1 = generic { haxePackages = haxe41Packages; };
+  haxe-example_4_2 = generic { haxePackages = haxe42Packages; };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fe141fb6b49c..78d90da85f4e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11511,9 +11511,11 @@ with pkgs;
     haxe_3_2
     ;
 
-  haxe = haxe_4_2;
-  haxePackages = recurseIntoAttrs (callPackage ./haxe-packages.nix { });
-  inherit (haxePackages) hxcpp;
+  haxe41Packages = recurseIntoAttrs (callPackage ./haxe-packages.nix { haxe = haxe_4_1; });
+  haxe42Packages = recurseIntoAttrs (callPackage ./haxe-packages.nix { haxe = haxe_4_2; });
+
+  haxePackages = haxe42Packages;
+  inherit (haxePackages) haxe hxcpp;
 
   hhvm = callPackage ../development/compilers/hhvm { };
 
diff --git a/pkgs/top-level/haxe-packages.nix b/pkgs/top-level/haxe-packages.nix
index 66faa6f7cdbc..9b76d7141cae 100644
--- a/pkgs/top-level/haxe-packages.nix
+++ b/pkgs/top-level/haxe-packages.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchzip, fetchFromGitHub, haxe, neko, jdk, mono }:
+{ stdenv, lib, fetchzip, fetchFromGitHub, haxe, neko }:
 
 let
   self = haxePackages;
@@ -59,15 +59,17 @@ let
         } // attrs.meta;
       });
 
+    inherit haxe;
+
     hxcpp = buildHaxeLib rec {
       libname = "hxcpp";
-      version = "4.1.15";
-      sha256 = "1ybxcvwi4655563fjjgy6xv5c78grjxzadmi3l1ghds48k1rh50p";
+      version = "4.2.1";
+      sha256 = "10ijb8wiflh46bg30gihg7fyxpcf26gibifmq5ylx0fam4r51lhp";
       postFixup = ''
-        for f in $out/lib/haxe/${withCommas libname}/${withCommas version}/{,project/libs/nekoapi/}bin/Linux{,64}/*; do
+        for f in ${placeholder "out"}/lib/haxe/${withCommas libname}/${withCommas version}/{,project/libs/nekoapi/}bin/Linux{,64}/*; do
           chmod +w "$f"
-          patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker)   "$f" || true
-          patchelf --set-rpath ${ lib.makeLibraryPath [ stdenv.cc.cc ] }  "$f" || true
+          patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker)  "$f" || true
+          patchelf --set-rpath       ${ lib.makeLibraryPath [ stdenv.cc.cc ] }  "$f" || true
         done
       '';
       meta.description = "Runtime support library for the Haxe C++ backend";
@@ -75,44 +77,32 @@ let
 
     hxjava = buildHaxeLib {
       libname = "hxjava";
-      version = "3.2.0";
-      sha256 = "1vgd7qvsdxlscl3wmrrfi5ipldmr4xlsiwnj46jz7n6izff5261z";
+      version = "4.2.0";
+      sha256 = "0y3pbp0khyfm3fscn8amnya6pc7lv6fn0hsghjqg843vjj54xax2";
       meta.description = "Support library for the Java backend of the Haxe compiler";
-      propagatedBuildInputs = [ jdk ];
     };
 
     hxcs = buildHaxeLib {
       libname = "hxcs";
-      version = "3.4.0";
-      sha256 = "0f5vgp2kqnpsbbkn2wdxmjf7xkl0qhk9lgl9kb8d5wdy89nac6q6";
+      version = "4.2.0";
+      sha256 = "0sszajl00ll11h2ljvadmsj6cqrjrvylbncd49ma5g6y6fl4c6wf";
       meta.description = "Support library for the C# backend of the Haxe compiler";
-      propagatedBuildInputs = [ mono ];
-    };
-
-    hxnodejs_4 = buildHaxeLib {
-      libname = "hxnodejs";
-      version = "4.0.9";
-      sha256 = "0b7ck48nsxs88sy4fhhr0x1bc8h2ja732zzgdaqzxnh3nir0bajm";
-      meta.description = "Extern definitions for node.js 4.x";
     };
 
-    hxnodejs_6 = let
-      libname = "hxnodejs";
-      version = "6.9.0";
-    in stdenv.mkDerivation {
-      name = "${libname}-${version}";
+    hxnodejs_12 = stdenv.mkDerivation rec {
+      pname = "hxnodejs";
+      version = "12.1.0";
       src = fetchFromGitHub {
         owner = "HaxeFoundation";
         repo = "hxnodejs";
-        rev = "cf80c6a";
-        sha256 = "0mdiacr5b2m8jrlgyd2d3vp1fha69lcfb67x4ix7l7zfi8g460gs";
+        rev = version;
+        sha256 = "17jy2rdbgrvm0adwdl3szsfm23i2k8dfw902x1xsjq6hzrhn4mdf";
       };
-      installPhase = installLibHaxe { inherit libname version; };
+      installPhase = installLibHaxe { libname = pname; inherit version; };
       meta = {
-        homepage = "http://lib.haxe.org/p/${libname}";
-        license = lib.licenses.bsd2;
+        homepage = "http://lib.haxe.org/p/${pname}";
         platforms = lib.platforms.all;
-        description = "Extern definitions for node.js 6.9";
+        description = "Extern definitions for node.js ${version}";
       };
     };
   };
