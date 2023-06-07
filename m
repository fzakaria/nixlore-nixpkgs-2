From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/79] haskellPackages.active: fix test issue revealed by QC-2.14.3
Date: Wed, 07 Jun 2023 10:46:55 +0000
Message-ID: <236431.patch.034d613977ef@nixpkgs.nixlore.dev>
In-Reply-To: <236431@nixpkgs.nixlore.dev>
References: <236431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236431/commits/034d613977ef2e471d3a204e827a4d40458ddfd7
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix           | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 74db7abe620e..94e4e6f14209 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -202,6 +202,16 @@ self: super: {
     ];
   }) super.statistics;
 
+  # QuickCheck-2.14.3 Rational generator reveals bug in tests
+  # https://github.com/diagrams/active/issues/43
+  active = appendPatches [
+    (pkgs.fetchpatch {
+      name = "active-test-zero-duration.patch";
+      url = "https://github.com/diagrams/active/commit/8fcc37c228a4d40fff3fa0d755f1de11b7c6a0c2.patch";
+      sha256 = "09wfmswr3rwy9qa2is6470bmkjnjbqkqdlg7ama3bii36yxrapyj";
+    })
+  ] super.active;
+
   # There are numerical tests on random data, that may fail occasionally
   lapack = dontCheck super.lapack;
 
