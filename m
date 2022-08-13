From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] maintainers: add serenity team
Date: Sat, 13 Aug 2022 19:36:55 +0000
Message-ID: <186484.patch.6577d99da84b@nixpkgs.nixlore.dev>
In-Reply-To: <186484@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484/commits/6577d99da84bf4c2211881cd1700b3f94fbdfdb9
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix             | 8 ++++++++
 pkgs/os-specific/serenity/default.nix | 4 ++--
 pkgs/os-specific/serenity/headers.nix | 2 +-
 pkgs/os-specific/serenity/rootfs.nix  | 2 +-
 4 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 249d39ef2fde..814c321011e1 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -800,6 +800,14 @@ with lib.maintainers; {
     shortName = "SageMath";
   };
 
+  serenity = {
+    members = [
+      emilytrau
+    ];
+    scope = "Maintain SerenityOS related packages.";
+    shortName = "SerenityOS";
+  };
+
   sphinx = {
     members = [
       SuperSandro2000
diff --git a/pkgs/os-specific/serenity/default.nix b/pkgs/os-specific/serenity/default.nix
index 15ca4457ce90..7c8c62d57f30 100644
--- a/pkgs/os-specific/serenity/default.nix
+++ b/pkgs/os-specific/serenity/default.nix
@@ -68,7 +68,7 @@ let
         description = "${pname}. A library for SerenityOS";
         homepage = "https://serenityos.org";
         license = licenses.bsd2;
-        maintainers = with maintainers; [ emilytrau ];
+        maintainers = teams.serenity.members;
         platforms = platforms.serenity;
       };
     };
@@ -107,7 +107,7 @@ let
       description = "Dynamic loader for SerenityOS";
       homepage = "https://serenityos.org";
       license = licenses.bsd2;
-      maintainers = with maintainers; [ emilytrau ];
+      maintainers = teams.serenity.members;
       platforms = platforms.serenity;
     };
   };
diff --git a/pkgs/os-specific/serenity/headers.nix b/pkgs/os-specific/serenity/headers.nix
index 97c24e344dc1..3d60cc39d89b 100644
--- a/pkgs/os-specific/serenity/headers.nix
+++ b/pkgs/os-specific/serenity/headers.nix
@@ -8,7 +8,7 @@ runCommand "serenity-headers-${version}" {
     description = "Header files for the SerenityOS kernel and LibC";
     homepage = "https://serenityos.org";
     license = licenses.bsd2;
-    maintainers = with maintainers; [ emilytrau ];
+    maintainers = teams.serenity.members;
     platforms = platforms.serenity;
   };
 }
diff --git a/pkgs/os-specific/serenity/rootfs.nix b/pkgs/os-specific/serenity/rootfs.nix
index 7aeb2fe021fb..39e91d4e51ae 100644
--- a/pkgs/os-specific/serenity/rootfs.nix
+++ b/pkgs/os-specific/serenity/rootfs.nix
@@ -80,7 +80,7 @@ stdenv.mkDerivation rec {
     description = "Graphical Unix-like operating system for desktop computers";
     homepage = "https://serenityos.org";
     license = licenses.bsd2;
-    maintainers = with maintainers; [ emilytrau ];
+    maintainers = teams.serenity.members;
     platforms = platforms.serenity;
   };
 }
