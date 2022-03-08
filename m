From: "Giulio De Pasquale" <depasquale+git@giugl.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] LLVM 10,11,12,13,14: add enableZ3 argument
Date: Tue, 08 Mar 2022 12:27:13 +0000
Message-ID: <163314.patch.4fe731a14ada@nixpkgs.nixlore.dev>
In-Reply-To: <163314@nixpkgs.nixlore.dev>
References: <163314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163314/commits/4fe731a14ada76cb5081ba21989cb4804d1f1e9f
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/10/llvm/default.nix | 6 +++++-
 pkgs/development/compilers/llvm/11/llvm/default.nix | 6 +++++-
 pkgs/development/compilers/llvm/12/llvm/default.nix | 6 +++++-
 pkgs/development/compilers/llvm/13/llvm/default.nix | 6 +++++-
 pkgs/development/compilers/llvm/14/llvm/default.nix | 6 +++++-
 5 files changed, 25 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/llvm/10/llvm/default.nix b/pkgs/development/compilers/llvm/10/llvm/default.nix
index bb1b90b36a92..64d64aeebace 100644
--- a/pkgs/development/compilers/llvm/10/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/10/llvm/default.nix
@@ -11,6 +11,7 @@
 , ncurses
 , version
 , release_version
+, z3
 , zlib
 , buildLlvmTools
 , debugVersion ? false
@@ -21,6 +22,7 @@
   || stdenv.isAarch32 # broken for the armv7l builder
 )
 , enablePolly ? true
+, enableZ3 ? (stdenv.hostPlatform == stdenv.buildPlatform) # enable Z3 only if not cross-compiling
 }:
 
 let
@@ -52,7 +54,8 @@ in stdenv.mkDerivation (rec {
     ++ optionals enableManpages [ python3.pkgs.sphinx python3.pkgs.recommonmark ];
 
   buildInputs = [ libxml2 libffi ]
-    ++ optional enablePFM libpfm; # exegesis
+    ++ optional enablePFM libpfm # exegesis
+    ++ optional enableZ3 z3;
 
   propagatedBuildInputs = [ ncurses zlib ];
 
@@ -179,6 +182,7 @@ in stdenv.mkDerivation (rec {
     "-DLLVM_HOST_TRIPLE=${stdenv.hostPlatform.config}"
     "-DLLVM_DEFAULT_TARGET_TRIPLE=${stdenv.hostPlatform.config}"
     "-DLLVM_ENABLE_DUMP=ON"
+    "-DLLVM_ENABLE_Z3_SOLVER=${if enableZ3 then "ON" else "OFF"}"
   ] ++ optionals enableManpages [
     "-DLLVM_BUILD_DOCS=ON"
     "-DLLVM_ENABLE_SPHINX=ON"
diff --git a/pkgs/development/compilers/llvm/11/llvm/default.nix b/pkgs/development/compilers/llvm/11/llvm/default.nix
index e8cfd23faa7e..32c273acf33a 100644
--- a/pkgs/development/compilers/llvm/11/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/11/llvm/default.nix
@@ -11,6 +11,7 @@
 , ncurses
 , version
 , release_version
+, z3
 , zlib
 , buildLlvmTools
 , debugVersion ? false
@@ -21,6 +22,7 @@
   || stdenv.isAarch32 # broken for the armv7l builder
 )
 , enablePolly ? false # TODO should be on by default
+, enableZ3 ? (stdenv.hostPlatform == stdenv.buildPlatform) # enable Z3 only if not cross-compiling
 }:
 
 let
@@ -52,7 +54,8 @@ in stdenv.mkDerivation (rec {
     ++ optionals enableManpages [ python3.pkgs.sphinx python3.pkgs.recommonmark ];
 
   buildInputs = [ libxml2 libffi ]
-    ++ optional enablePFM libpfm; # exegesis
+    ++ optional enablePFM libpfm # exegesis
+    ++ optional enableZ3 z3;
 
   propagatedBuildInputs = [ ncurses zlib ];
 
@@ -180,6 +183,7 @@ in stdenv.mkDerivation (rec {
     "-DLLVM_HOST_TRIPLE=${stdenv.hostPlatform.config}"
     "-DLLVM_DEFAULT_TARGET_TRIPLE=${stdenv.hostPlatform.config}"
     "-DLLVM_ENABLE_DUMP=ON"
+    "-DLLVM_ENABLE_Z3_SOLVER=${if enableZ3 then "ON" else "OFF"}"
   ] ++ optionals stdenv.hostPlatform.isStatic [
     # Disables building of shared libs, -fPIC is still injected by cc-wrapper
     "-DLLVM_ENABLE_PIC=OFF"
diff --git a/pkgs/development/compilers/llvm/12/llvm/default.nix b/pkgs/development/compilers/llvm/12/llvm/default.nix
index 2c035ee67a9e..ec02328dd4f8 100644
--- a/pkgs/development/compilers/llvm/12/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/12/llvm/default.nix
@@ -11,6 +11,7 @@
 , ncurses
 , version
 , release_version
+, z3
 , zlib
 , buildLlvmTools
 , debugVersion ? false
@@ -21,6 +22,7 @@
   || stdenv.isAarch32 # broken for the armv7l builder
 )
 , enablePolly ? false
+, enableZ3 ? (stdenv.hostPlatform == stdenv.buildPlatform) # enable Z3 only if not cross-compiling
 }:
 
 let
@@ -52,7 +54,8 @@ in stdenv.mkDerivation (rec {
     ++ optionals enableManpages [ python3.pkgs.sphinx python3.pkgs.recommonmark ];
 
   buildInputs = [ libxml2 libffi ]
-    ++ optional enablePFM libpfm; # exegesis
+    ++ optional enablePFM libpfm # exegesis
+    ++ optional enableZ3 z3;
 
   propagatedBuildInputs = optionals (stdenv.buildPlatform == stdenv.hostPlatform) [ ncurses ]
     ++ [ zlib ];
@@ -169,6 +172,7 @@ in stdenv.mkDerivation (rec {
     "-DLLVM_HOST_TRIPLE=${stdenv.hostPlatform.config}"
     "-DLLVM_DEFAULT_TARGET_TRIPLE=${stdenv.hostPlatform.config}"
     "-DLLVM_ENABLE_DUMP=ON"
+    "-DLLVM_ENABLE_Z3_SOLVER=${if enableZ3 then "ON" else "OFF"}"
   ] ++ optionals stdenv.hostPlatform.isStatic [
     # Disables building of shared libs, -fPIC is still injected by cc-wrapper
     "-DLLVM_ENABLE_PIC=OFF"
diff --git a/pkgs/development/compilers/llvm/13/llvm/default.nix b/pkgs/development/compilers/llvm/13/llvm/default.nix
index abfb2b36d18f..ecbcc353480e 100644
--- a/pkgs/development/compilers/llvm/13/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/13/llvm/default.nix
@@ -11,6 +11,7 @@
 , ncurses
 , version
 , release_version
+, z3
 , zlib
 , which
 , buildLlvmTools
@@ -22,6 +23,7 @@
   || stdenv.isAarch32 # broken for the armv7l builder
 )
 , enablePolly ? false
+, enableZ3 ? (stdenv.hostPlatform == stdenv.buildPlatform) # enable Z3 only if not cross-compiling
 }:
 
 let
@@ -44,7 +46,8 @@ in stdenv.mkDerivation (rec {
     ++ optionals enableManpages [ python3.pkgs.sphinx python3.pkgs.recommonmark ];
 
   buildInputs = [ libxml2 libffi ]
-    ++ optional enablePFM libpfm; # exegesis
+    ++ optional enablePFM libpfm # exegesis
+    ++ optional enableZ3 z3;
 
   propagatedBuildInputs = optionals (stdenv.hostPlatform == stdenv.buildPlatform) [ ncurses ]
     ++ [ zlib ];
@@ -132,6 +135,7 @@ in stdenv.mkDerivation (rec {
     "-DLLVM_HOST_TRIPLE=${stdenv.hostPlatform.config}"
     "-DLLVM_DEFAULT_TARGET_TRIPLE=${stdenv.hostPlatform.config}"
     "-DLLVM_ENABLE_DUMP=ON"
+    "-DLLVM_ENABLE_Z3_SOLVER=${if enableZ3 then "ON" else "OFF"}"
   ] ++ optionals stdenv.hostPlatform.isStatic [
     # Disables building of shared libs, -fPIC is still injected by cc-wrapper
     "-DLLVM_ENABLE_PIC=OFF"
diff --git a/pkgs/development/compilers/llvm/14/llvm/default.nix b/pkgs/development/compilers/llvm/14/llvm/default.nix
index d2059cc66ba2..8af0a4ce8a7d 100644
--- a/pkgs/development/compilers/llvm/14/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/14/llvm/default.nix
@@ -12,6 +12,7 @@
 , ncurses
 , version
 , release_version
+, z3
 , zlib
 , which
 , buildLlvmTools
@@ -23,6 +24,7 @@
   || stdenv.isAarch32 # broken for the armv7l builder
 )
 , enablePolly ? false
+, enableZ3 ? (stdenv.hostPlatform == stdenv.buildPlatform) # enable Z3 only if not cross-compiling
 } @args:
 
 let
@@ -53,7 +55,8 @@ in stdenv.mkDerivation (rec {
     ++ optionals enableManpages [ python3.pkgs.sphinx python3.pkgs.recommonmark ];
 
   buildInputs = [ libxml2 libffi ]
-    ++ optional enablePFM libpfm; # exegesis
+    ++ optional enablePFM libpfm # exegesis
+    ++ optional enableZ3 z3;
 
   propagatedBuildInputs = [ ncurses zlib ];
 
@@ -127,6 +130,7 @@ in stdenv.mkDerivation (rec {
     "-DLLVM_HOST_TRIPLE=${stdenv.hostPlatform.config}"
     "-DLLVM_DEFAULT_TARGET_TRIPLE=${stdenv.hostPlatform.config}"
     "-DLLVM_ENABLE_DUMP=ON"
+    "-DLLVM_ENABLE_Z3_SOLVER=${if enableZ3 then "ON" else "OFF"}"
   ] ++ optionals stdenv.hostPlatform.isStatic [
     # Disables building of shared libs, -fPIC is still injected by cc-wrapper
     "-DLLVM_ENABLE_PIC=OFF"
