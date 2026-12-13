From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lomiri.lomiri-session: enable strictDeps
Date: Sun, 13 Dec 2026 10:24:08 +0000
Message-ID: <601781.patch.4792832ed42b@nixpkgs.nixlore.dev>
In-Reply-To: <601781@nixpkgs.nixlore.dev>
References: <601781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601781/commits/4792832ed42b6d8f89eccd177abd15d1930bc474
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/data/lomiri-session/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/lomiri/data/lomiri-session/default.nix b/pkgs/desktops/lomiri/data/lomiri-session/default.nix
index 5a0011b0ae1b..f96259c73c5c 100644
--- a/pkgs/desktops/lomiri/data/lomiri-session/default.nix
+++ b/pkgs/desktops/lomiri/data/lomiri-session/default.nix
@@ -44,8 +44,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       --replace-fail '@CMAKE_INSTALL_FULL_LIBEXECDIR@/lomiri-session/run-systemd-session' '${lib.getExe' xdg-user-dirs "xdg-user-dirs-update"} && @CMAKE_INSTALL_FULL_LIBEXECDIR@/lomiri-session/run-systemd-session'
   '';
 
-  # Checks for run-time tools at configure-time
-  strictDeps = false;
+  strictDeps = true;
 
   __structuredAttrs = true;
 
@@ -72,10 +71,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   cmakeFlags = [
     # Requires lomiri-system-compositor -> not ported to Mir 2.x yet
     (lib.cmakeBool "ENABLE_TOUCH_SESSION" false)
+    (lib.cmakeFeature "DUAE_BIN" (lib.getExe' dbus "dbus-update-activation-environment"))
   ];
 
   postInstall = ''
-    patchShebangs $out/bin/lomiri-session
+    patchShebangs --host $out/bin/lomiri-session
   '';
 
   preFixup = ''
