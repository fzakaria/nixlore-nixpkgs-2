From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] haskellPackages.graphviz: allow hspec 2.8.5
Date: Mon, 07 Mar 2022 20:15:48 +0000
Message-ID: <163203.patch.c90db6bd1fe8@nixpkgs.nixlore.dev>
In-Reply-To: <163203@nixpkgs.nixlore.dev>
References: <163203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163203/commits/c90db6bd1fe899650452fc0f0a7140ffa5f2893a
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix        | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 90c89adf94f5..723b5dea9188 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -136,6 +136,9 @@ self: super: {
     })
   ] super.flat;
 
+  # Too strict bound on hspec: https://github.com/ivan-m/graphviz/issues/55
+  graphviz = doJailbreak super.graphviz;
+
   # https://github.com/techtangents/ablist/issues/1
   ABList = dontCheck super.ABList;
 
@@ -2232,4 +2235,14 @@ self: super: {
   # The shipped Setup.hs file is broken.
   csv = overrideCabal (drv: { preCompileBuildDriver = "rm Setup.hs"; }) super.csv;
 
+  random-fu = assert pkgs.lib.versionOlder super.random-fu.version "0.3.0.0";
+    overrideCabal (drv: {
+      version = "0.3.0.0";
+      sha256 = "1iz4b8742pshzsscy6pq39x4pndvyrydzrn968fzav9b1y6ib7d1";
+      revision = null;
+      editedCabalFile = null;
+    }) (super.random-fu.overide {
+      rvar = self.rvar_0_3_0_0;
+    });
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
