From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/45] risor: 0.15.0 -> 0.17.0
Date: Thu, 31 Aug 2023 13:42:36 +0000
Message-ID: <252574.patch.6e7daaa64130@nixpkgs.nixlore.dev>
In-Reply-To: <252574@nixpkgs.nixlore.dev>
References: <252574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252574/commits/6e7daaa64130ce302798dea8587f19a7ca9f9204
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/risor-io/risor/compare/v0.15.0...v0.17.0

Changelog: https://github.com/risor-io/risor/releases/tag/v0.17.0
---
 pkgs/development/interpreters/risor/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/interpreters/risor/default.nix b/pkgs/development/interpreters/risor/default.nix
index f5e44792627c9..149d386fff396 100644
--- a/pkgs/development/interpreters/risor/default.nix
+++ b/pkgs/development/interpreters/risor/default.nix
@@ -7,18 +7,21 @@
 
 buildGoModule rec {
   pname = "risor";
-  version = "0.15.0";
+  version = "0.17.0";
 
   src = fetchFromGitHub {
     owner = "risor-io";
     repo = "risor";
     rev = "v${version}";
-    hash = "sha256-aBUM/+mAuQ+JUOqeMtRYpOwdKbD6An9/Nc2Q6YDnUmE=";
+    hash = "sha256-/7jUz2180m+YVyE9z4UKOhVv0DSqrCWdkyAftluMHeo=";
   };
 
-  sourceRoot = "${src.name}/cmd/risor";
+  proxyVendor = true;
+  vendorHash = "sha256-OUQY5yzsbMS81gRb1mIvkRHal4mvOE2Na2HAsqkeWG4=";
 
-  vendorHash = "sha256-vlrYmY70nEAI8FSsMzZtuLMt8+aVi0jDX7PGKRMw4r8=";
+  subPackages = [
+    "cmd/risor"
+  ];
 
   ldflags = [
     "-s"
@@ -41,3 +44,4 @@ buildGoModule rec {
     maintainers = with maintainers; [ figsoda ];
   };
 }
+
