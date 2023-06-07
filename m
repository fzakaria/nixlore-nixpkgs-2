From: "Manu [tennox]" <tennox+git@txlab.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] format task-keeper/default.nix
Date: Wed, 07 Jun 2023 20:24:44 +0000
Message-ID: <236516.patch.4f9b9c0e5d59@nixpkgs.nixlore.dev>
In-Reply-To: <236516@nixpkgs.nixlore.dev>
References: <236516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236516/commits/4f9b9c0e5d595f9ecbe99c1ae564b99b5ab21050
X-GitHub-Login: tennox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/236516
---
 pkgs/tools/misc/task-keeper/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/task-keeper/default.nix b/pkgs/tools/misc/task-keeper/default.nix
index 7550406eed80..7e73786cd52e 100644
--- a/pkgs/tools/misc/task-keeper/default.nix
+++ b/pkgs/tools/misc/task-keeper/default.nix
@@ -5,20 +5,21 @@ rustPlatform.buildRustPackage rec {
   version = "0.25.0";
 
   src = fetchFromGitHub {
-    owner = "tennox"; # Using my fork because of https://github.com/linux-china/task-keeper/pull/5
+    owner =
+      "tennox"; # Using my fork because of https://github.com/linux-china/task-keeper/pull/5
     repo = "task-keeper";
     rev = "4e39d65d01c44b44ae9876d8a3cb37066ce9f3f7";
     hash = "sha256-l/sqYuFrSDJN4Y9NN2fpkEI7AWctezLRi/pNAkPmHRk=";
   };
 
-  cargoLock = {
-    lockFile = "${./.}/Cargo.lock";
-  };
-  doCheck = false; # tests depend on many packages (java, node, python, sbt, ...) - which I'm not currently willing to set up 😅
+  cargoLock = { lockFile = "${./.}/Cargo.lock"; };
+  doCheck =
+    false; # tests depend on many packages (java, node, python, sbt, ...) - which I'm not currently willing to set up 😅
 
   meta = with lib; {
     homepage = "https://github.com/linux-china/task-keeper";
-    description = "CLI to manage tasks from different task runners or package managers";
+    description =
+      "CLI to manage tasks from different task runners or package managers";
     license = licenses.asl20;
     maintainers = with maintainers; [ tennox ];
     mainProgram = "tk";
