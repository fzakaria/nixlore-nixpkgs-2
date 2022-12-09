From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] vsce: fix tests
Date: Fri, 09 Dec 2022 02:46:48 +0000
Message-ID: <205234.patch.79c59547c028@nixpkgs.nixlore.dev>
In-Reply-To: <205234@nixpkgs.nixlore.dev>
References: <205234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205234/commits/79c59547c028c60e0535b478c64df2ea6d9a4bf3
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/vsce/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/vsce/default.nix b/pkgs/development/tools/vsce/default.nix
index 89959b544ed8..1d25ea22b757 100644
--- a/pkgs/development/tools/vsce/default.nix
+++ b/pkgs/development/tools/vsce/default.nix
@@ -7,6 +7,8 @@
 , python3
 , testers
 , vsce
+, nodePackages
+, git
 }:
 
 buildNpmPackage rec {
@@ -33,6 +35,8 @@ buildNpmPackage rec {
   makeCacheWritable = true;
   npmFlags = [ "--legacy-peer-deps" ];
 
+  checkInputs = [ nodePackages.yarn git ];
+
   passthru.tests.version = testers.testVersion {
     package = vsce;
   };
