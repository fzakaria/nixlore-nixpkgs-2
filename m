From: "Nadim Kobeissi" <nadim@symbolic.software>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mcontrolcenter: fix formatting
Date: Sun, 27 Aug 2023 17:20:20 +0000
Message-ID: <251816.patch.16007bb5769e@nixpkgs.nixlore.dev>
In-Reply-To: <251816@nixpkgs.nixlore.dev>
References: <251816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251816/commits/16007bb5769e68793a249b7806944a77be1a981c
X-GitHub-Login: nadimkobeissi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/mcontrolcenter/derivation.nix       | 22 +++++++++----------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/pkgs/os-specific/linux/mcontrolcenter/derivation.nix b/pkgs/os-specific/linux/mcontrolcenter/derivation.nix
index e0cc4c22db436..545ed1354bf54 100644
--- a/pkgs/os-specific/linux/mcontrolcenter/derivation.nix
+++ b/pkgs/os-specific/linux/mcontrolcenter/derivation.nix
@@ -41,22 +41,20 @@ stdenv.mkDerivation (finalAttrs: rec {
   ];
 
   installPhase = ''
-    	install -Dm755 mcontrolcenter $out/bin/mcontrolcenter
-    	install -Dm755 helper/mcontrolcenter-helper $out/libexec/mcontrolcenter-helper
-    	install -Dm644  $src/resources/mcontrolcenter.svg $out/share/icons/hicolor/32x32/apps/mcontrolcenter.svg
-    	install -Dm644 $src/src/helper/mcontrolcenter-helper.conf $out/share/dbus-1/system.d/mcontrolcenter-helper.conf
-      mkdir -p $out/share/dbus-1/system-services
-      echo "[D-BUS Service]" >> $out/share/dbus-1/system-services/mcontrolcenter.helper.service
-      echo "Name=mcontrolcenter.helper" >> $out/share/dbus-1/system-services/mcontrolcenter.helper.service
-      echo "Exec=$out/libexec/mcontrolcenter-helper" >> $out/share/dbus-1/system-services/mcontrolcenter.helper.service
-      echo "User=root" >> $out/share/dbus-1/system-services/mcontrolcenter.helper.service
+    install -Dm755 mcontrolcenter $out/bin/mcontrolcenter
+    install -Dm755 helper/mcontrolcenter-helper $out/libexec/mcontrolcenter-helper
+    install -Dm644  $src/resources/mcontrolcenter.svg $out/share/icons/hicolor/32x32/apps/mcontrolcenter.svg
+    install -Dm644 $src/src/helper/mcontrolcenter-helper.conf $out/share/dbus-1/system.d/mcontrolcenter-helper.conf
+    mkdir -p $out/share/dbus-1/system-services
+    echo "[D-BUS Service]" >> $out/share/dbus-1/system-services/mcontrolcenter.helper.service
+    echo "Name=mcontrolcenter.helper" >> $out/share/dbus-1/system-services/mcontrolcenter.helper.service
+    echo "Exec=$out/libexec/mcontrolcenter-helper" >> $out/share/dbus-1/system-services/mcontrolcenter.helper.service
+    echo "User=root" >> $out/share/dbus-1/system-services/mcontrolcenter.helper.service
   '';
 
   meta = with lib; {
     homepage = "https://github.com/dmitry-s93/MControlCenter";
-    description = ''
-      An application that allows you to change the settings of MSI laptops running Linux.";
-    '';
+    description = "An application that allows you to change the settings of MSI laptops running Linux.";
     licencse = licenses.gpl3;
     platforms = with platforms; linux;
     # maintainers = [ maintainers.nadimkobeissi ];
