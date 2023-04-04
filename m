From: "Yueh-Shun Li" <44064051+ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] singularity-tools: move defaultSingularity let-in to the top
Date: Tue, 04 Apr 2023 11:15:16 +0000
Message-ID: <224636.patch.0771b7ebb983@nixpkgs.nixlore.dev>
In-Reply-To: <224636@nixpkgs.nixlore.dev>
References: <224636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224636/commits/0771b7ebb983b9464c0075587ef998e72b28c415
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/singularity-tools/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/singularity-tools/default.nix b/pkgs/build-support/singularity-tools/default.nix
index 647d415fb24c..7c0a5c2b3131 100644
--- a/pkgs/build-support/singularity-tools/default.nix
+++ b/pkgs/build-support/singularity-tools/default.nix
@@ -11,6 +11,10 @@
 , singularity
 , storeDir ? builtins.storeDir
 }:
+
+let
+  defaultSingularity = singularity;
+in
 rec {
   shellScript = name: text:
     writeScript name ''
@@ -20,9 +24,6 @@ rec {
     '';
 
   buildImage =
-    let
-      defaultSingularity = singularity;
-    in
     { name
     , contents ? [ ]
     , diskSize ? 1024
