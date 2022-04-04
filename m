From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos tests atop: don't allow unfree packages
Date: Mon, 04 Apr 2022 11:23:44 +0000
Message-ID: <167163.patch.9879ee9c8800@nixpkgs.nixlore.dev>
In-Reply-To: <167163@nixpkgs.nixlore.dev>
References: <167163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167163/commits/9879ee9c88000a2a3de34c512b0f0ed85a51f997
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are not supposed to enable the use of unfree packages in Nixpkgs.
---
 nixos/tests/atop.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/nixos/tests/atop.nix b/nixos/tests/atop.nix
index d9304834692c..ec10369a24fd 100644
--- a/nixos/tests/atop.nix
+++ b/nixos/tests/atop.nix
@@ -182,10 +182,6 @@ in
   atopgpu = makeTest {
     name = "atop-atopgpu";
     nodes.machine = {
-      nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (getName pkg) [
-        "cudatoolkit"
-      ];
-
       programs.atop = {
         enable = true;
         atopgpu.enable = true;
@@ -205,10 +201,6 @@ in
   everything = makeTest {
     name = "atop-everthing";
     nodes.machine = {
-      nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (getName pkg) [
-        "cudatoolkit"
-      ];
-
       programs.atop = {
         enable = true;
         settings = {
