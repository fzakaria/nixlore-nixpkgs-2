From: "Joseph Long" <me@joseph-long.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixos/vagrant-virtualbox-image: use new virtualbox.params to effect audio/usb disabling
Date: Tue, 20 Oct 2020 04:33:23 +0000
Message-ID: <101120.patch.b9ad54d33712@nixpkgs.nixlore.dev>
In-Reply-To: <101120@nixpkgs.nixlore.dev>
References: <101120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101120/commits/b9ad54d3371200b7d11cad170ededa703cc36f49
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualisation/vagrant-virtualbox-image.nix      | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/vagrant-virtualbox-image.nix b/nixos/modules/virtualisation/vagrant-virtualbox-image.nix
index 965f1bd8a865..2a921894ab61 100644
--- a/nixos/modules/virtualisation/vagrant-virtualbox-image.nix
+++ b/nixos/modules/virtualisation/vagrant-virtualbox-image.nix
@@ -8,8 +8,13 @@
     ./virtualbox-image.nix
   ];
 
-  virtualbox.vmHasAudio = false;
-  virtualbox.vmHasUSB = false;
+  virtualbox.params = {
+    audio = "none";
+    audioin = "off";
+    audioout = "off";
+    usb = "off";
+    usbehci = "off";
+  };
   sound.enable = false;
   documentation.man.enable = false;
   documentation.nixos.enable = false;
@@ -41,6 +46,7 @@
       # 4. move the ovf to the fixed location
       mv *.ovf box.ovf
 
+      # 5. generate OVF manifest file
       rm *.mf
       touch box.mf
       for fname in *; do
@@ -48,7 +54,7 @@
         echo "SHA256($fname)= $checksum" >> box.mf
       done
 
-      # 5. compress everything back together
+      # 6. compress everything back together
       tar --owner=0 --group=0 --sort=name --numeric-owner -czf $out .
     '';
 }
