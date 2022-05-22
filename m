From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] top-level: null package
Date: Sun, 22 May 2022 17:38:42 +0000
Message-ID: <174032.patch.3696d825c364@nixpkgs.nixlore.dev>
In-Reply-To: <174032@nixpkgs.nixlore.dev>
References: <174032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174032/commits/3696d825c3642d1081dd457016a0d6a377c3fabe
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/top-level/all-packages.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5ebb7608596b..cb4cb8bb0bd1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -84,6 +84,12 @@ with pkgs;
   # For convenience, allow callers to get the path to Nixpkgs.
   path = ../..;
 
+  # For convenience, an empty package.
+  null = stdenvNoCC.mkDerivation {
+    name = "null";
+    installPhase = "mkdir $out";
+    dontUnpack = true;
+  };
 
   ### Helper functions.
   inherit lib config overlays;
