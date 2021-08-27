From: "kvtb" <76634406+kvtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] tests.haxe: minor cleanup
Date: Fri, 27 Aug 2021 10:42:52 +0000
Message-ID: <135894.patch.8d9a943bca1b@nixpkgs.nixlore.dev>
In-Reply-To: <135894@nixpkgs.nixlore.dev>
References: <135894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135894/commits/8d9a943bca1b2d9fca920eca33b3ff46bc528af4
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/haxe/default.nix | 283 ++++++++++++++++++-------------------
 1 file changed, 140 insertions(+), 143 deletions(-)

diff --git a/pkgs/test/haxe/default.nix b/pkgs/test/haxe/default.nix
index 05f894216d07..c673b8de4448 100644
--- a/pkgs/test/haxe/default.nix
+++ b/pkgs/test/haxe/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchFromGitHub
 , neko
 , nodejs
-, llvmPackages_13
+, llvmPackages
 , python2, python3
 , lua52Packages, lua53Packages, luajitPackages
 , php74, php80
@@ -11,161 +11,158 @@
 }:
 
 let
-  generic = { haxePackages }:
-    let
-      src = fetchFromGitHub {
-        owner = "lukaskj";
-        repo = "haxe-example";
-        rev = "8158623a0918d7f5ea2a8dd3e0e5bb16f91c4e48";
-        sha256 = "02qkfnh7cwsqan52ajvipgng2k0mfk13059k6g0mvxdhd96k40h9";
-      };
-    in {
-      run = stdenv.mkDerivation {
-        pname = "haxe-example-run";
+  src = fetchFromGitHub {
+    owner = "lukaskj";
+    repo = "haxe-example";
+    rev = "8158623a0918d7f5ea2a8dd3e0e5bb16f91c4e48";
+    sha256 = "02qkfnh7cwsqan52ajvipgng2k0mfk13059k6g0mvxdhd96k40h9";
+  };
+  generic = { haxePackages }: {
+    run = stdenv.mkDerivation {
+      pname = "haxe-example-run";
+      inherit (haxePackages.haxe) version;
+      inherit src;
+      nativeBuildInputs = [ haxePackages.haxe ];
+      doInstallCheck = true;
+      installCheckPhase = "haxe run.hxml";
+    };
+    neko-exe = stdenv.mkDerivation {
+      pname = "haxe-example-neko-exe";
+      inherit (haxePackages.haxe) version;
+      inherit src;
+      nativeBuildInputs = [ haxePackages.haxe neko ];
+      buildPhase = "haxe build-executable.hxml";
+      installPhase = "install -D -t ${placeholder "out"} dist/neko/build";
+      doInstallCheck = true;
+      installCheckPhase = "${placeholder "out"}/build";
+    };
+    neko-n = stdenv.mkDerivation {
+      pname = "haxe-example-neko-n";
+      inherit (haxePackages.haxe) version;
+      inherit src;
+      nativeBuildInputs = [ haxePackages.haxe neko ];
+      buildPhase = "haxe build-executable.hxml";
+      installPhase = "install -Dm444 -t ${placeholder "out"} dist/neko/build.n";
+      doInstallCheck = true;
+      installCheckPhase = "neko ${placeholder "out"}/build.n";
+    };
+    js = stdenv.mkDerivation {
+      pname = "haxe-example-js";
+      inherit (haxePackages.haxe) version;
+      inherit src;
+      postPatch = ''substituteInPlace src/Main.hx --replace 'Sys.systemName()' '"Sys.systemName()"' '';  # https://github.com/lukaskj/haxe-example/issues/1
+      nativeBuildInputs = [ haxePackages.haxe haxePackages.hxnodejs_12 ];
+      buildPhase = "haxe build-js.hxml";
+      installPhase = "install -Dm444 -t ${placeholder "out"} dist/build.js";
+      doInstallCheck = true;
+      installCheckInputs = [ nodejs ];
+      installCheckPhase = "node ${placeholder "out"}/build.js";
+    };
+  } // (
+    lib.mapAttrs (name: {python}:
+      stdenv.mkDerivation {
+        pname = "haxe-example-${name}";
         inherit (haxePackages.haxe) version;
         inherit src;
         nativeBuildInputs = [ haxePackages.haxe ];
+        buildPhase = "haxe build-python.hxml";
+        installPhase = "install -Dm444 -t ${placeholder "out"} dist/build.py";
         doInstallCheck = true;
-        installCheckPhase = "haxe run.hxml";
-      };
-      neko-exe = stdenv.mkDerivation {
-        pname = "haxe-example-neko-exe";
+        installCheckInputs = [ python ];
+        installCheckPhase = "python ${placeholder "out"}/build.py";
+        meta.broken = haxePackages.haxe.version == "4.2.3"; # the loop never ends
+      })
+    {
+      python2 = { python = python2; };
+      python3 = { python = python3; };
+    }
+  ) // (
+    lib.mapAttrs (name: {stdenv}:
+      stdenv.mkDerivation {
+        pname = "haxe-example-${name}";
         inherit (haxePackages.haxe) version;
         inherit src;
-        nativeBuildInputs = [ haxePackages.haxe neko ];
-        buildPhase = "haxe build-executable.hxml";
-        installPhase = "install -D -t ${placeholder "out"} dist/neko/build";
+        nativeBuildInputs = [ haxePackages.haxe haxePackages.hxcpp ];
+        buildPhase = "haxe build-cpp.hxml";
+        installPhase = "install -Dt ${placeholder "out"} dist/cpp/Main";
         doInstallCheck = true;
-        installCheckPhase = "${placeholder "out"}/build";
-      };
-      neko-n = stdenv.mkDerivation {
-        pname = "haxe-example-neko-n";
+        installCheckPhase = "${placeholder "out"}/Main";
+      })
+    {
+      cpp   = { stdenv = stdenv; };
+      clang = { stdenv = llvmPackages.stdenv; };
+    }
+  ) // (
+    lib.mapAttrs (name: {php}:
+      stdenv.mkDerivation {
+        pname = "haxe-example-${name}";
         inherit (haxePackages.haxe) version;
         inherit src;
-        nativeBuildInputs = [ haxePackages.haxe neko ];
-        buildPhase = "haxe build-executable.hxml";
-        installPhase = "install -Dm444 -t ${placeholder "out"} dist/neko/build.n";
+        nativeBuildInputs = [ haxePackages.haxe ];
+        buildPhase = "haxe build-php.hxml";
+        installPhase = "cp -r dist/php ${placeholder "out"}";
         doInstallCheck = true;
-        installCheckPhase = "neko ${placeholder "out"}/build.n";
-      };
-      js = stdenv.mkDerivation {
-        pname = "haxe-example-js";
+        installCheckInputs = [ php ];
+        installCheckPhase = "php ${placeholder "out"}/index.php";
+      })
+    {
+      php74 = { php = php74; };
+      php80 = { php = php80; };
+    }
+  ) // (
+    lib.mapAttrs (name: {luaPackages}:
+      stdenv.mkDerivation {
+        pname = "haxe-example-${name}";
         inherit (haxePackages.haxe) version;
         inherit src;
-        postPatch = ''substituteInPlace src/Main.hx --replace 'Sys.systemName()' '"Sys.systemName()"' '';  # https://github.com/lukaskj/haxe-example/issues/1
-        nativeBuildInputs = [ haxePackages.haxe haxePackages.hxnodejs_12 ];
-        buildPhase = "haxe build-js.hxml";
-        installPhase = "install -Dm444 -t ${placeholder "out"} dist/build.js";
+        nativeBuildInputs = [ haxePackages.haxe ];
+        buildPhase = "haxe build-lua.hxml";
+        installPhase = "install -Dm444 -t ${placeholder "out"} dist/build.lua";
         doInstallCheck = true;
-        installCheckInputs = [ nodejs ];
-        installCheckPhase = "node ${placeholder "out"}/build.js";
-      };
-    } // (
-      lib.mapAttrs (name: {python}:
-        stdenv.mkDerivation {
-          pname = "haxe-example-${name}";
-          inherit (haxePackages.haxe) version;
-          inherit src;
-          nativeBuildInputs = [ haxePackages.haxe ];
-          buildPhase = "haxe build-python.hxml";
-          installPhase = "install -Dm444 -t ${placeholder "out"} dist/build.py";
-          doInstallCheck = true;
-          installCheckInputs = [ python ];
-          installCheckPhase = "python ${placeholder "out"}/build.py";
-          meta.broken = haxePackages.haxe.version == "4.2.3"; # the loop never ends
-        })
-      {
-        python2 = { python = python2; };
-        python3 = { python = python3; };
-      }
-    ) // (
-      lib.mapAttrs (name: {stdenv}:
-        stdenv.mkDerivation {
-          pname = "haxe-example-${name}";
-          inherit (haxePackages.haxe) version;
-          inherit src;
-          nativeBuildInputs = [ haxePackages.haxe haxePackages.hxcpp ];
-          buildPhase = "haxe build-cpp.hxml";
-          installPhase = "install -Dt ${placeholder "out"} dist/cpp/Main";
-          doInstallCheck = true;
-          installCheckPhase = "${placeholder "out"}/Main";
-        })
-      {
-        cpp   = { stdenv = stdenv; };
-        clang = { stdenv = llvmPackages_13.stdenv; };
-      }
-    ) // (
-      lib.mapAttrs (name: {php}:
-        stdenv.mkDerivation {
-          pname = "haxe-example-${name}";
-          inherit (haxePackages.haxe) version;
-          inherit src;
-          nativeBuildInputs = [ haxePackages.haxe ];
-          buildPhase = "haxe build-php.hxml";
-          installPhase = "cp -r dist/php ${placeholder "out"}";
-          doInstallCheck = true;
-          installCheckInputs = [ php ];
-          installCheckPhase = "php ${placeholder "out"}/index.php";
-        })
-      {
-        php74 = { php = php74; };
-        php80 = { php = php80; };
-      }
-   ) // (
-      lib.mapAttrs (name: {luaPackages}:
-        stdenv.mkDerivation {
-          pname = "haxe-example-${name}";
-          inherit (haxePackages.haxe) version;
-          inherit src;
-          nativeBuildInputs = [ haxePackages.haxe ];
-          buildPhase = "haxe build-lua.hxml";
-          installPhase = "install -Dm444 -t ${placeholder "out"} dist/build.lua";
-          doInstallCheck = true;
-          installCheckInputs = [ luaPackages.lua luaPackages.luautf8 ];
-          installCheckPhase = "lua ${placeholder "out"}/build.lua";
-        })
-      {
-        lua52  = { luaPackages = lua52Packages;  };
-        lua53  = { luaPackages = lua53Packages;  };
-        luajit = { luaPackages = luajitPackages; };
-      }
-   ) // (
-      lib.mapAttrs (name: {jre}:
-        stdenv.mkDerivation {
-          pname = "haxe-example-${name}";
-          inherit (haxePackages.haxe) version;
-          inherit src;
-          nativeBuildInputs = [ haxePackages.haxe haxePackages.hxjava ];
-          buildPhase = "haxe build-java.hxml";
-          installPhase = "install -Dm444 -t ${placeholder "out"} dist/java/Main.jar";
-          doInstallCheck = true;
-          installCheckInputs = [ jre ];
-          installCheckPhase = "java -jar ${placeholder "out"}/Main.jar";
-        })
-      {
-        java8  = { jre = jre8;  };
-        java11 = { jre = jdk11; };
-      }
-   ) // (
-      lib.mapAttrs (name: {mono}:
-        stdenv.mkDerivation {
-          pname = "haxe-example-${name}";
-          inherit (haxePackages.haxe) version;
-          inherit src;
-          nativeBuildInputs = [ haxePackages.haxe haxePackages.hxcs ];
-          buildPhase = "haxe build-cs.hxml";
-          installPhase = "install -Dm444 -t ${placeholder "out"} dist/cs/bin/Main.exe";
-          doInstallCheck = true;
-          installCheckInputs = [ mono ];
-          installCheckPhase = "mono ${placeholder "out"}/Main.exe";
-        })
-      {
-        mono4  = { mono = mono4; };
-        mono5  = { mono = mono5; };
-        mono6  = { mono = mono6; };
-      }
-    );
-
+        installCheckInputs = [ luaPackages.lua luaPackages.luautf8 ];
+        installCheckPhase = "lua ${placeholder "out"}/build.lua";
+      })
+    {
+      lua52  = { luaPackages = lua52Packages;  };
+      lua53  = { luaPackages = lua53Packages;  };
+      luajit = { luaPackages = luajitPackages; };
+    }
+  ) // (
+    lib.mapAttrs (name: {jre}:
+      stdenv.mkDerivation {
+        pname = "haxe-example-${name}";
+        inherit (haxePackages.haxe) version;
+        inherit src;
+        nativeBuildInputs = [ haxePackages.haxe haxePackages.hxjava ];
+        buildPhase = "haxe build-java.hxml";
+        installPhase = "install -Dm444 -t ${placeholder "out"} dist/java/Main.jar";
+        doInstallCheck = true;
+        installCheckInputs = [ jre ];
+        installCheckPhase = "java -jar ${placeholder "out"}/Main.jar";
+      })
+    {
+      java8  = { jre = jre8;  };
+      java11 = { jre = jdk11; };
+    }
+  ) // (
+    lib.mapAttrs (name: {mono}:
+      stdenv.mkDerivation {
+        pname = "haxe-example-${name}";
+        inherit (haxePackages.haxe) version;
+        inherit src;
+        nativeBuildInputs = [ haxePackages.haxe haxePackages.hxcs ];
+        buildPhase = "haxe build-cs.hxml";
+        installPhase = "install -Dm444 -t ${placeholder "out"} dist/cs/bin/Main.exe";
+        doInstallCheck = true;
+        installCheckInputs = [ mono ];
+        installCheckPhase = "mono ${placeholder "out"}/Main.exe";
+      })
+    {
+      mono4  = { mono = mono4; };
+      mono5  = { mono = mono5; };
+      mono6  = { mono = mono6; };
+    }
+  );
 in {
   haxe-example_4_1 = generic { haxePackages = haxe41Packages; };
   haxe-example_4_2 = generic { haxePackages = haxe42Packages; };
