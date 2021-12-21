From: "Victor Fuentes" <vmfuentes64@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove unnecessary changes and fix desktop file
Date: Tue, 21 Dec 2021 05:25:52 +0000
Message-ID: <151508.patch.ac01b627811e@nixpkgs.nixlore.dev>
In-Reply-To: <151508@nixpkgs.nixlore.dev>
References: <151508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151508/commits/ac01b627811e25b7372da7ea85c184d52111d3fa
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/calamares/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/calamares/default.nix b/pkgs/tools/misc/calamares/default.nix
index 68d538278611..9466ef10963c 100644
--- a/pkgs/tools/misc/calamares/default.nix
+++ b/pkgs/tools/misc/calamares/default.nix
@@ -33,18 +33,17 @@ mkDerivation rec {
 
   postPatch = ''
     sed -e "s,/usr/bin/calamares,$out/bin/calamares," \
-        -i calamares.desktop \
         -i com.github.calamares.calamares.policy
 
+    sed -e "s,pkexec calamares,pkexec $out/bin/calamares," \
+        -i calamares.desktop
+
     sed -e 's,/usr/share/zoneinfo,${tzdata}/share/zoneinfo,' \
         -i src/modules/locale/SetTimezoneJob.cpp \
-        -i src/modules/locale/Tests.cpp \
         -i src/libcalamares/locale/TimeZone.cpp \
-        -i src/libcalamares/locale/zone-extractor.py
 
     sed -e 's,/usr/share/X11/xkb/rules/base.lst,${xkeyboard_config}/share/X11/xkb/rules/base.lst,' \
         -i src/modules/keyboard/keyboardwidget/keyboardglobal.cpp \
-        -i src/modules/keyboard/layout-extractor.py
 
     sed -e 's,"ckbcomp","${ckbcomp}/bin/ckbcomp",' \
         -i src/modules/keyboard/keyboardwidget/keyboardpreview.cpp
