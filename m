From: "Mauricio Scheffer" <mauricioscheffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ultima-xu4: init at 1.3
Date: Wed, 03 Aug 2022 21:49:57 +0000
Message-ID: <185063.patch.25f008029016@nixpkgs.nixlore.dev>
In-Reply-To: <185063@nixpkgs.nixlore.dev>
References: <185063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185063/commits/25f008029016c4fb7fd5f4f8c7a81f05fe591ae6
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ul/ultima-xu4/package.nix | 42 ++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ul/ultima-xu4/package.nix

diff --git a/pkgs/by-name/ul/ultima-xu4/package.nix b/pkgs/by-name/ul/ultima-xu4/package.nix
new file mode 100644
index 000000000000..7171686ff5c9
--- /dev/null
+++ b/pkgs/by-name/ul/ultima-xu4/package.nix
@@ -0,0 +1,42 @@
+{
+  lib
+, writeShellScriptBin
+, symlinkJoin
+, xu4
+}:
+
+let
+  ultima4 = builtins.fetchurl {
+    url = "https://archive.org/download/msdos_Ultima_IV_-_Quest_of_the_Avatar_1985/Ultima_IV_-_Quest_of_the_Avatar_1985.zip";
+    sha256 = "sha256:162cafvayzb0zxs0j5ximvlzbdknahhvic5fk7mhmi1zcj0d5gkb";
+  };
+  upgrade = builtins.fetchurl {
+    url = "https://bitbucket.org/mcmagi/ultima-exodus/downloads/u4upgrade-1.3.zip";
+    sha256 = "sha256:0n6abhi82j0gbf38c98nym3b3lpan9hnb0ypnb0p9gpk25rw62j0";
+  };
+  launchScript = "ultima4";
+  launch = writeShellScriptBin launchScript ''
+    mkdir -p ~/.local/share/xu4
+    ln -sf ${ultima4} ~/.local/share/xu4/ultima4.zip
+    ln -sf ${upgrade} ~/.local/share/xu4/u4upgrad.zip
+    ${xu4}/bin/xu4 $@
+  '';
+in
+symlinkJoin rec {
+  pname = "ultima-xu4";
+  version = "1.3";
+
+  name = "${pname}-${version}";
+
+  paths = [ launch ];
+
+  meta = with lib; {
+    description = "Role-playing video game";
+    homepage = "https://en.wikipedia.org/wiki/Ultima_IV:_Quest_of_the_Avatar";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.unfree;
+    platforms = xu4.meta.platforms;
+    maintainers = with maintainers; [ mausch ];
+    mainProgram = launchScript;
+  };
+}
