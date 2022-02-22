From: "Deniz Alp" <denizalpd@ogr.iu.edu.tr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.xdot: Apply patch bumping upper bound on base
Date: Tue, 22 Feb 2022 12:23:26 +0000
Message-ID: <161363.patch.2a5cfdd956a2@nixpkgs.nixlore.dev>
In-Reply-To: <161363@nixpkgs.nixlore.dev>
References: <161363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161363/commits/2a5cfdd956a22c8547d54d1f76ca0d71585cd2c3
X-GitHub-Login: dalpd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 9fbc45de14aa..196a6a682029 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -49,6 +49,14 @@ self: super: {
   ghc-datasize = disableLibraryProfiling super.ghc-datasize;
   ghc-vis = disableLibraryProfiling super.ghc-vis;
 
+  # The upper bound on xdot's base dependency broke the build of xdot and its
+  # dependants so here we bump it:
+  # > https://github.com/def-/xdot/pull/12
+  xdot = appendPatch (pkgs.fetchpatch {
+    url = "https://github.com/def-/xdot/commit/574dce2b834917126590f4a3df53c00fb7f4fee1.patch";
+    sha256 = "sha256-T5mo/XHBMFup6hlqEvIT+VbLGRuGEe4qigJtJCL5KmQ=";
+  }) super.xdot;
+
   # We can remove this once fakedata version gets to 1.0.1 as the test suite
   # works fine there.
   fakedata = dontCheck super.fakedata;
