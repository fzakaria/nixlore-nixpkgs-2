From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gnome: let nautilus show audio/video properties
Date: Sun, 30 Oct 2022 08:33:20 +0000
Message-ID: <198617.patch.3be14764e7b8@nixpkgs.nixlore.dev>
In-Reply-To: <198617@nixpkgs.nixlore.dev>
References: <198617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198617/commits/3be14764e7b83f4c6e52028ff9ba14ace2f4378e
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ref https://github.com/NixOS/nixpkgs/issues/53631.
---
 nixos/modules/services/x11/desktop-managers/gnome.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index 9c1978e362bc..69f50200f618 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -525,6 +525,14 @@ in
       # Override default mimeapps for nautilus
       environment.sessionVariables.XDG_DATA_DIRS = [ "${mimeAppsList}/share" ];
 
+      # For nautilus to show audio/video file properties
+      environment.sessionVariables.GST_PLUGIN_SYSTEM_PATH_1_0 = map (x: "${x}/lib/gstreamer-1.0") [
+        pkgs.gst_all_1.gst-libav
+        pkgs.gst_all_1.gst-plugins-bad
+        pkgs.gst_all_1.gst-plugins-good
+        pkgs.gst_all_1.gst-plugins-ugly
+      ];
+
       environment.pathsToLink = [
         "/share/nautilus-python/extensions"
       ];
