From: "Jean-Philippe Cugnet" <jean-philippe@cugnet.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mixxx: install udev rules for HID controllers
Date: Fri, 10 Jul 2020 15:07:38 +0000
Message-ID: <92854.patch.f36b9ed5e8a1@nixpkgs.nixlore.dev>
In-Reply-To: <92854@nixpkgs.nixlore.dev>
References: <92854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92854/commits/f36b9ed5e8a1f273c4d9fa2d722cc1f6e7099285
X-GitHub-Login: ejpcmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mixxx/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/applications/audio/mixxx/default.nix b/pkgs/applications/audio/mixxx/default.nix
index f889d9e1e8d2..a050aff1ad1f 100644
--- a/pkgs/applications/audio/mixxx/default.nix
+++ b/pkgs/applications/audio/mixxx/default.nix
@@ -48,6 +48,19 @@ mkDerivation rec {
     "--set LOCALE_ARCHIVE ${glibcLocales}/lib/locale/locale-archive"
   ];
 
+  # NOTE: Remove this workaround when upstream SConscript installs the udev
+  # rules at the correct location.
+  postInstall = stdenv.lib.optionalString stdenv.isLinux ''
+    rules="$src/res/linux/mixxx.usb.rules"
+    if [ ! -f "$rules" ]; then
+        echo "$rules is missing, must update the Nix file."
+        exit 1
+    fi
+
+    mkdir -p "$out/lib/udev/rules.d"
+    cp "$rules" "$out/lib/udev/rules.d/69-mixxx-usb-uaccess.rules"
+  '';
+
   meta = with stdenv.lib; {
     homepage = "https://mixxx.org";
     description = "Digital DJ mixing software";
