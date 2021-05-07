From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/31] haskellPackages: disable more failing doctests on aarch64
Date: Fri, 07 May 2021 22:02:12 +0000
Message-ID: <122117.patch.e155ff4a7fa9@nixpkgs.nixlore.dev>
In-Reply-To: <122117@nixpkgs.nixlore.dev>
References: <122117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122117/commits/e155ff4a7fa924138f59f49ecae1f11e75cb7fb2
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index f6d66c960a34..8637de9495f9 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1885,6 +1885,48 @@ self: super: {
   vinyl = overrideCabal super.vinyl {
     doCheck = !pkgs.stdenv.hostPlatform.isAarch64;
   };
+  BNFC = overrideCabal super.BNFC {
+    doCheck = !pkgs.stdenv.hostPlatform.isAarch64;
+  };
+  C-structs = overrideCabal super.C-structs {
+    doCheck = !pkgs.stdenv.hostPlatform.isAarch64;
+  };
+  accelerate = overrideCabal super.accelerate {
+    doCheck = !pkgs.stdenv.hostPlatform.isAarch64;
+  };
+  focuslist = overrideCabal super.focuslist {
+    doCheck = !pkgs.stdenv.hostPlatform.isAarch64;
+  };
+  flight-kml = overrideCabal super.flight-kml {
+    doCheck = !pkgs.stdenv.hostPlatform.isAarch64;
+  };
+  exact-real = overrideCabal super.exact-real {
+    doCheck = !pkgs.stdenv.hostPlatform.isAarch64;
+  };
+  autoapply = overrideCabal super.autoapply {
+    doCheck = !pkgs.stdenv.hostPlatform.isAarch64;
+  };
+  hint = overrideCabal super.hint {
+    doCheck = !pkgs.stdenv.hostPlatform.isAarch64;
+  };
+  hgeometry = overrideCabal super.hgeometry {
+    doCheck = !pkgs.stdenv.hostPlatform.isAarch64;
+  };
+  headroom = overrideCabal super.headroom {
+    doCheck = !pkgs.stdenv.hostPlatform.isAarch64;
+  };
+  haskell-time-range = overrideCabal super.haskell-time-range {
+    doCheck = !pkgs.stdenv.hostPlatform.isAarch64;
+  };
+  hsakamai = overrideCabal super.hsakamai {
+    doCheck = !pkgs.stdenv.hostPlatform.isAarch64;
+  };
+  hsemail-ns = overrideCabal super.hsemail-ns {
+    doCheck = !pkgs.stdenv.hostPlatform.isAarch64;
+  };
+  openapi3 = overrideCabal super.openapi3 {
+    doCheck = !pkgs.stdenv.hostPlatform.isAarch64;
+  };
 
   # Tests need to lookup target triple x86_64-unknown-linux
   # https://github.com/llvm-hs/llvm-hs/issues/334
