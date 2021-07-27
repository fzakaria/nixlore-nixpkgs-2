From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] switch shell to oil
Date: Tue, 27 Jul 2021 12:27:10 +0000
Message-ID: <131676.patch.cb174b04d34a@nixpkgs.nixlore.dev>
In-Reply-To: <131676@nixpkgs.nixlore.dev>
References: <131676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131676/commits/cb174b04d34a77163cabc9468a310e3b424a7c11
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/darwin/default.nix  |  4 +++
 pkgs/top-level/all-packages.nix | 44 +++++++++++++++++++++++++++------
 2 files changed, 40 insertions(+), 8 deletions(-)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 37faf08056a3..0d1755ff6271 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -590,6 +590,7 @@ rec {
           gmp
           libiconv
           brotli.lib
+          ncurses6
         ] ++ lib.optional haveKRB5 libkrb5) ++
         (with pkgs."${finalLlvmPackages}"; [
           libcxx
@@ -748,6 +749,8 @@ rec {
         ncurses.man
         gnused
         bash
+        burning-oil
+        oil
         gawk
         gnugrep
         patch
@@ -763,6 +766,7 @@ rec {
         brotli.lib
         cc.expand-response-params
         libxml2.out
+        ncurses6
       ] ++ lib.optional haveKRB5 libkrb5
       ++ lib.optionals localSystem.isAarch64 [
         pkgs.updateAutotoolsGnuConfigScriptsHook
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 048e3f95e384..cee92f8776dc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11373,15 +11373,42 @@ with pkgs;
   bash_4 = lowPrio (callPackage ../shells/bash/4.4.nix {
     binutils = stdenv.cc.bintools;
   });
-  bash = lowPrio (callPackage ../shells/bash/5.1.nix {
-    binutils = stdenv.cc.bintools;
-  });
+  # bash = lowPrio (callPackage ../shells/bash/5.1.nix {
+  #   binutils = stdenv.cc.bintools;
+  # });
+  bash = lowPrio (burning-oil);
+  burning-oil = pkgs.runCommand "bash-oil" {
+    passthru.shellPath = "/bin/bash";
+    meta.platforms = lib.platforms.all;
+  } ''
+    mkdir -p $out/bin
+    cat <<PROG > $out/bin/bash
+    #!${oil-uninteractive}/bin/osh
+    exec ${oil-uninteractive}/bin/osh -x "\$@"
+    PROG
+    chmod +x "$out/bin/bash"
+    ln -s ${oil-uninteractive}/bin/osh $out/bin/sh
+  '';
+
   # WARNING: this attribute is used by nix-shell so it shouldn't be removed/renamed
-  bashInteractive = callPackage ../shells/bash/5.1.nix {
-    binutils = stdenv.cc.bintools;
-    interactive = true;
-    withDocs = true;
-  };
+  # bashInteractive = callPackage ../shells/bash/5.1.nix {
+  #   binutils = stdenv.cc.bintools;
+  #   interactive = true;
+  #   withDocs = true;
+  # };
+  bashInteractive = burning-interactive-oil;
+  
+  burning-interactive-oil = pkgs.runCommand "bash-oil" {
+    passthru.shellPath = "/bin/bash";
+  } ''
+    mkdir -p $out/bin
+    cat <<PROG > $out/bin/bash
+    #!${oil}/bin/osh
+    exec ${oil}/bin/osh -x "\$@"
+    PROG
+    chmod +x "$out/bin/bash"
+    ln -s ${oil}/bin/osh $out/bin/sh
+  '';
 
   bashInteractive_4 = lowPrio (callPackage ../shells/bash/4.4.nix {
     binutils = stdenv.cc.bintools;
@@ -11430,6 +11457,7 @@ with pkgs;
   oh = callPackage ../shells/oh { };
 
   oil = callPackage ../shells/oil { };
+  oil-uninteractive = callPackage ../shells/oil { withReadline=false; };
 
   oksh = callPackage ../shells/oksh { };
 
