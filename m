From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kdiskmark: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 23:06:50 +0000
Message-ID: <601581.patch.db41bc1c070f@nixpkgs.nixlore.dev>
In-Reply-To: <601581@nixpkgs.nixlore.dev>
References: <601581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601581/commits/db41bc1c070fd3f68e15bf1ee1f959c2a9f4ca41
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kd/kdiskmark/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/kd/kdiskmark/package.nix b/pkgs/by-name/kd/kdiskmark/package.nix
index 46003e968649..0ab2669d36ab 100644
--- a/pkgs/by-name/kd/kdiskmark/package.nix
+++ b/pkgs/by-name/kd/kdiskmark/package.nix
@@ -18,13 +18,17 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = with kdePackages; [
     cmake
-    extra-cmake-modules
     wrapQtAppsHook
   ];
 
   buildInputs = with kdePackages; [
+    # find_package(ECM) only searches host inputs under strictDeps
+    extra-cmake-modules
     qtbase
     qttools
     polkit-qt-1
