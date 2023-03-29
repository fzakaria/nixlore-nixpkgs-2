From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fundoc: 0.4.2 -> 0.5.0
Date: Wed, 29 Mar 2023 14:06:19 +0000
Message-ID: <223755.patch.23b8ca67e092@nixpkgs.nixlore.dev>
In-Reply-To: <223755@nixpkgs.nixlore.dev>
References: <223755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223755/commits/23b8ca67e092cdf9b61f5b7a38b555047ea1fe19
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/csssr/fundoc/compare/v0.4.2...v0.5.0
---
 pkgs/development/tools/fundoc/default.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/tools/fundoc/default.nix b/pkgs/development/tools/fundoc/default.nix
index dfeab3a6efd7..b53298046a21 100644
--- a/pkgs/development/tools/fundoc/default.nix
+++ b/pkgs/development/tools/fundoc/default.nix
@@ -2,29 +2,29 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "fundoc";
-  version = "0.4.2";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
-    owner = "csssr";
+    owner = "daynin";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-qmsr4bhErpMzS71NhLep0EWimZb/S3aEhMbeBNa5y8E=";
+    hash = "sha256-8WWaYgfqGWrTV2EEeSPz1BN2ur7gsxFiHeDNMJdVDcw=";
   };
 
   cargoPatches = [
-    # https://github.com/CSSSR/fundoc/pull/36
+    # updates outdated lock file and fixes a test
     (fetchpatch {
-      name = "update-dependencies-for-rust-1.64.patch";
-      url = "https://github.com/CSSSR/fundoc/commit/9e0c5f747088467b70bd385fcb8888950351143f.patch";
-      hash = "sha256-JUTwMdxxt+2jst9DyqgkblZodBSYJzaDtjiLRQ8mJFU=";
+      name = "fix-tests.patch";
+      url = "https://github.com/daynin/fundoc/commit/7dd3cf53a1d1ed72b00bf38ea3a45ba4590da7ef.patch";
+      hash = "sha256-9Xsw2P4t9gzwc/qDU6U5+HZevPiQOOQo88gybC8QpyM=";
     })
   ];
 
-  cargoHash = "sha256-1gKxFznoGYGme0UicP73FQt8CnI9IeyHJxLgRcLffm0=";
+  cargoHash = "sha256-yapFUkG2JfGb3N3iVEDpQunOyRnbNTs+q3zQ23B23/s=";
 
   meta = with lib; {
     description = "Language agnostic documentation generator";
-    homepage = "https://github.com/csssr/fundoc";
+    homepage = "https://github.com/daynin/fundoc";
     license = licenses.mit;
     maintainers = with maintainers; [ figsoda ];
   };
