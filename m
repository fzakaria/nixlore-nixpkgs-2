From: "InternetUnexplorer" <internetunexplorer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kwin-lowlatency: init at 5.20.5
Date: Sun, 10 Jan 2021 23:32:23 +0000
Message-ID: <108987.patch.32b42e516d78@nixpkgs.nixlore.dev>
In-Reply-To: <108987@nixpkgs.nixlore.dev>
References: <108987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108987/commits/32b42e516d78e440e229bd2b401e33eac7382f8b
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plasma-5/3rdparty/kwin/kwin-lowlatency.nix    | 15 +++++++++++++++
 pkgs/desktops/plasma-5/default.nix                |  1 +
 pkgs/top-level/aliases.nix                        |  1 +
 pkgs/top-level/all-packages.nix                   |  2 +-
 4 files changed, 18 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/desktops/plasma-5/3rdparty/kwin/kwin-lowlatency.nix

diff --git a/pkgs/desktops/plasma-5/3rdparty/kwin/kwin-lowlatency.nix b/pkgs/desktops/plasma-5/3rdparty/kwin/kwin-lowlatency.nix
new file mode 100644
index 000000000000..b4395035b7a3
--- /dev/null
+++ b/pkgs/desktops/plasma-5/3rdparty/kwin/kwin-lowlatency.nix
@@ -0,0 +1,15 @@
+{ kwin, fetchpatch }:
+
+let
+  pname = "kwin-lowlatency";
+  version = "5.20.5";
+in kwin.overrideAttrs (o: {
+  name = "${pname}-${version}";
+
+  patches = (o.patches or [ ]) ++ [
+    (fetchpatch {
+      url = "https://tildearrow.org/storage/kwin-lowlatency/kwin-lowlatency-${version}.patch";
+      sha256 = "14lzv38kkypqjwgdcd8f7lm7366y7cj08l3lh8qq1b49pza0zb2w";
+    })
+  ];
+})
diff --git a/pkgs/desktops/plasma-5/default.nix b/pkgs/desktops/plasma-5/default.nix
index 014f794b5e83..057fd9e7b120 100644
--- a/pkgs/desktops/plasma-5/default.nix
+++ b/pkgs/desktops/plasma-5/default.nix
@@ -143,6 +143,7 @@ let
 
       thirdParty = let inherit (libsForQt5) callPackage; in {
         plasma-applet-caffeine-plus = callPackage ./3rdparty/addons/caffeine-plus.nix { };
+        kwin-lowlatency = callPackage ./3rdparty/kwin/kwin-lowlatency.nix { };
         kwin-dynamic-workspaces = callPackage ./3rdparty/kwin/scripts/dynamic-workspaces.nix { };
         kwin-tiling = callPackage ./3rdparty/kwin/scripts/tiling.nix { };
         krohnkite = callPackage ./3rdparty/kwin/scripts/krohnkite.nix { };
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5b5a91c116a3..48298a1199df 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -851,6 +851,7 @@ mapAliases ({
   ;
   inherit (plasma5.thirdParty)
     plasma-applet-caffeine-plus
+    kwin-lowlatency
     kwin-dynamic-workspaces
     kwin-tiling
     krohnkite
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 42b6c9d60268..c3303de1dde0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15845,7 +15845,7 @@ in
     ;
 
     inherit ((plasma5.override { libsForQt5 = self; }).thirdParty)
-      plasma-applet-caffeine-plus kwin-dynamic-workspaces kwin-tiling krohnkite
+      plasma-applet-caffeine-plus kwin-lowlatency kwin-dynamic-workspaces kwin-tiling krohnkite
     ;
 
     ### KDE APPLICATIONS
