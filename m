From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] out-of-tree: 2.0.4 -> 2.1.0
Date: Sat, 08 Jul 2023 07:02:01 +0000
Message-ID: <242205.patch.ac98cdd7e542@nixpkgs.nixlore.dev>
In-Reply-To: <242205@nixpkgs.nixlore.dev>
References: <242205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242205/commits/ac98cdd7e542c2add9385e2b169ff6d382718429
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/out-of-tree/default.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/tools/out-of-tree/default.nix b/pkgs/development/tools/out-of-tree/default.nix
index f76c96dd6f81..bdcf7af88520 100644
--- a/pkgs/development/tools/out-of-tree/default.nix
+++ b/pkgs/development/tools/out-of-tree/default.nix
@@ -1,18 +1,19 @@
-{ lib, buildGoModule, fetchgit, qemu, docker, which, makeWrapper }:
+{ lib, buildGoModule, fetchFromGitHub, qemu, makeWrapper }:
 
 buildGoModule rec {
   pname = "out-of-tree";
-  version = "2.0.4";
+  version = "2.1.0";
 
-  nativeBuildInputs = [ makeWrapper ];
-
-  src = fetchgit {
-    rev = "refs/tags/v${version}";
-    url = "https://code.dumpstack.io/tools/${pname}.git";
-    sha256 = "sha256-D2LiSDnF7g1h0XTulctCnZ+I6FZSLA0XRd9LQLOMP9c=";
+  src = fetchFromGitHub {
+    owner = "out-of-tree";
+    repo = "out-of-tree";
+    rev = "v${version}";
+    hash = "sha256-FXB3HM73sYKFaXrwOXXPVnsTGyZPHzU6Kf7JRAV2Cpw=";
   };
 
-  vendorSha256 = "sha256-p1dqzng3ak9lrnzrEABhE1TP1lM2Ikc8bmvp5L3nUp0=";
+  vendorHash = "sha256-p1dqzng3ak9lrnzrEABhE1TP1lM2Ikc8bmvp5L3nUp0=";
+
+  nativeBuildInputs = [ makeWrapper ];
 
   doCheck = false;
 
