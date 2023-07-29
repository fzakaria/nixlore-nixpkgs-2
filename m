From: "gp2112" <me@guip.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onionshare-gui: add patch to fix qrcode
Date: Sat, 29 Jul 2023 22:24:46 +0000
Message-ID: <246108.patch.3d6d095d8492@nixpkgs.nixlore.dev>
In-Reply-To: <246108@nixpkgs.nixlore.dev>
References: <246108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246108/commits/3d6d095d8492c0031271882f815d11f88be549c5
X-GitHub-Login: gp2112
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/onionshare/default.nix |  1 +
 .../networking/onionshare/fix-qrcode-gui.patch     | 14 ++++++++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/applications/networking/onionshare/fix-qrcode-gui.patch

diff --git a/pkgs/applications/networking/onionshare/default.nix b/pkgs/applications/networking/onionshare/default.nix
index 49193a384a63..df7e3283090a 100644
--- a/pkgs/applications/networking/onionshare/default.nix
+++ b/pkgs/applications/networking/onionshare/default.nix
@@ -124,6 +124,7 @@ rec {
         inherit tor meek obfs4 snowflake;
         inherit (tor) geoip;
       })
+      ./fix-qrcode-gui.patch
     ];
 
     disable = !isPy3k;
diff --git a/pkgs/applications/networking/onionshare/fix-qrcode-gui.patch b/pkgs/applications/networking/onionshare/fix-qrcode-gui.patch
new file mode 100644
index 000000000000..97ee3817ab68
--- /dev/null
+++ b/pkgs/applications/networking/onionshare/fix-qrcode-gui.patch
@@ -0,0 +1,14 @@
+diff --git desktop/onionshare/widgets.py desktop/onionshare/widgets.py
+index 64a07703..bca974fb 100644
+--- desktop/onionshare/widgets.py
++++ desktop/onionshare/widgets.py
+@@ -101,7 +101,7 @@ class Image(qrcode.image.base.BaseImage):
+     A custom Image class, for use with the QR Code pixmap.
+     """
+ 
+-    def __init__(self, border, width, box_size):
++    def __init__(self, border, width, box_size, *args, **kargs):
+         self.border = border
+         self.width = width
+         self.box_size = box_size
+
