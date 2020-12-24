From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cakelisp: init at 0.1.0
Date: Thu, 24 Dec 2020 15:38:29 +0000
Message-ID: <107439.c750913177@nixpkgs.nixlore.dev>
In-Reply-To: <107439@nixpkgs.nixlore.dev>
References: <107439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107439#issuecomment-750913177
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on darwin, the chain of `substituteInPlace` seems unnecessary now.

```diff
diff --git a/pkgs/development/compilers/cakelisp/default.nix b/pkgs/development/compilers/cakelisp/default.nix
index cff39bb76fb..1911307e07d 100644
--- a/pkgs/development/compilers/cakelisp/default.nix
+++ b/pkgs/development/compilers/cakelisp/default.nix
@@ -1,38 +1,27 @@
-{ stdenv, lib, fetchFromGitHub, clang, jam }:
+{ stdenv, fetchFromGitHub, gcc, jam }:
 
 stdenv.mkDerivation {
   pname = "cakelisp";
-  version = "unstable-2020-12-21";
+  version = "unstable-2020-12-23";
 
   src = fetchFromGitHub {
     owner = "makuto";
     repo = "cakelisp";
-    rev = "226bb4385a6fb6d61d37a5be8100004a140e5f65";
-    sha256 = "05fyj9a8m44kc3lzyqz4a8dnwa2rpcq981ryszsacywsng46nb01";
+    rev = "1754288817ea325b466a6b80d2c29beff6f5580a";
+    sha256 = "1l7vg4y3ysxdjk3hn8mbhcnw3k3lnpa268j39k8m0m7b45p6lgwa";
   };
 
   nativeBuildInputs = [ jam ];
 
-  buildInputs = [ clang ];
+  buildInputs = [ gcc ];
 
   postPatch = ''
-    substituteInPlace src/Logging.hpp --replace 'log;' 'gLog;'
-    substituteInPlace src/Logging.cpp --replace 'log =' 'gLog ='
-    substituteInPlace src/Utilities.cpp --replace 'log.' 'gLog.'
-    substituteInPlace src/Tokenizer.cpp --replace 'log.' 'gLog.'
-    substituteInPlace src/FileUtilities.cpp --replace 'log.' 'gLog.'
-    substituteInPlace src/Main.cpp --replace 'log.' 'gLog.'
-    substituteInPlace src/Evaluator.cpp --replace 'log.' 'gLog.'
-    substituteInPlace src/Writer.cpp --replace 'log.' 'gLog.'
-    substituteInPlace src/RunProcess.cpp --replace 'log.' 'gLog.'
-    substituteInPlace src/ModuleManager.cpp --replace 'log.' 'gLog.'
-
-    ${lib.optionalString stdenv.isDarwin "substituteInPlace Jamrules --replace 'OS_DEPENDENT_LINKFLAGS = --export-dynamic ;' 'OS_DEPENDENT_LINKFLAGS = -export_dynamic ;'"}
+    ${stdenv.lib.optionalString stdenv.isDarwin "substituteInPlace Jamrules --replace 'OS_DEPENDENT_LINKFLAGS = --export-dynamic ;' 'OS_DEPENDENT_LINKFLAGS = -export_dynamic ;'"}
 
     substituteInPlace runtime/HotReloading.cake \
-        --replace '"/usr/bin/clang++"' '"${clang}/bin/clang++"'
+        --replace '"/usr/bin/g++"' '"${gcc}/bin/g++"'
     substituteInPlace src/ModuleManager.cpp \
-        --replace '"/usr/bin/clang++"' '"${clang}/bin/clang++"'
+        --replace '"/usr/bin/g++"' '"${gcc}/bin/g++"'
   '';
 
   buildPhase = ''jam "-j$NIX_BUILD_CORES"'';
```
