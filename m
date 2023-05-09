From: "xapkohheh" <xapkohheh@something.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] houdini: added missing libs to targetPkgs
Date: Tue, 09 May 2023 08:29:51 +0000
Message-ID: <230832.patch.23b7205f46eb@nixpkgs.nixlore.dev>
In-Reply-To: <230832@nixpkgs.nixlore.dev>
References: <230832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230832/commits/23b7205f46eb29b4e6e6e8d210dd6270e056c9d8
X-GitHub-Login: permahorse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/houdini/default.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/applications/misc/houdini/default.nix b/pkgs/applications/misc/houdini/default.nix
index 62e4630dc04f..a1c78118e710 100644
--- a/pkgs/applications/misc/houdini/default.nix
+++ b/pkgs/applications/misc/houdini/default.nix
@@ -18,11 +18,19 @@ buildFHSEnv rec {
     libxkbcommon
     libudev0-shim
     tbb
+    xwayland
+    qt5.qtwayland
+    nettools  # needed by licensing tools
+    bintools  # needed for ld and other tools, so ctypes can find/load sos from python
+    ocl-icd  # needed for opencl
+    numactl  # needed by hfs ocl backend
+    ncurses5  # needed by hfs ocl backend
   ] ++ (with xorg; [
     libICE
     libSM
     libXmu
     libXi
+    libXt
     libXext
     libX11
     libXrender
@@ -34,6 +42,14 @@ buildFHSEnv rec {
     libXtst
     libxcb
     libXScrnSaver
+    libXrandr
+    libxcb
+    xcbutil
+    xcbutilimage
+    xcbutilrenderutil
+    xcbutilcursor
+    xcbutilkeysyms
+    xcbutilwm
   ]);
 
   passthru = {
