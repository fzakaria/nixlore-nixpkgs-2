From: "Matt Huszagh" <huszaghmatt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] surelog: move openjdk and python packages to nativebuildinputs
Date: Mon, 16 May 2022 04:46:21 +0000
Message-ID: <173225.patch.f2ec2efd269a@nixpkgs.nixlore.dev>
In-Reply-To: <173225@nixpkgs.nixlore.dev>
References: <173225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173225/commits/f2ec2efd269a588d8d4710f3bc9e5ab4d3c0ec72
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/surelog/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/science/logic/surelog/default.nix b/pkgs/applications/science/logic/surelog/default.nix
index 5f845510cc23..c1dc98351d17 100644
--- a/pkgs/applications/science/logic/surelog/default.nix
+++ b/pkgs/applications/science/logic/surelog/default.nix
@@ -24,15 +24,15 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     pkg-config
-  ];
-
-  buildInputs = [
-    libuuid
     openjdk11
     (python3.withPackages (p: with p; [
       psutil
       orderedmultidict
     ]))
+  ];
+
+  buildInputs = [
+    libuuid
     gperftools
   ];
 
