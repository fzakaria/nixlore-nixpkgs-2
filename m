From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nncp: cleanup darwin.apple_sdk_11_0.callPackage usage
Date: Tue, 08 Nov 2022 21:29:53 +0000
Message-ID: <200269.patch.2f2eb1afdc30@nixpkgs.nixlore.dev>
In-Reply-To: <200269@nixpkgs.nixlore.dev>
References: <200269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200269/commits/2f2eb1afdc30e8ee8335aae199010551b41c6c16
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b70b510d21f5..54fe0a9ec795 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30609,10 +30609,7 @@ with pkgs;
 
   ninjas2 = callPackage ../applications/audio/ninjas2 {};
 
-  nncp = (
-    if stdenv.isDarwin
-    then darwin.apple_sdk_11_0.callPackage
-    else callPackage) ../tools/misc/nncp { };
+  nncp = darwin.apple_sdk_11_0.callPackage ../tools/misc/nncp { };
 
   notion = callPackage ../applications/window-managers/notion { };
 
