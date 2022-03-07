From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] haskellPackages: clean up accidentally commited override
Date: Mon, 07 Mar 2022 20:15:49 +0000
Message-ID: <163203.patch.a62bfb18cc1d@nixpkgs.nixlore.dev>
In-Reply-To: <163203@nixpkgs.nixlore.dev>
References: <163203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163203/commits/a62bfb18cc1db491d365cc64f903940ea24b9ccd
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix           | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 723b5dea9188..694b4208c09a 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2235,14 +2235,4 @@ self: super: {
   # The shipped Setup.hs file is broken.
   csv = overrideCabal (drv: { preCompileBuildDriver = "rm Setup.hs"; }) super.csv;
 
-  random-fu = assert pkgs.lib.versionOlder super.random-fu.version "0.3.0.0";
-    overrideCabal (drv: {
-      version = "0.3.0.0";
-      sha256 = "1iz4b8742pshzsscy6pq39x4pndvyrydzrn968fzav9b1y6ib7d1";
-      revision = null;
-      editedCabalFile = null;
-    }) (super.random-fu.overide {
-      rvar = self.rvar_0_3_0_0;
-    });
-
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
