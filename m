From: "Kiara Grouwstra" <kiara.grouwstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.emoji-copy: Init
Date: Fri, 06 Oct 2023 00:29:25 +0000
Message-ID: <259282.patch.a85e9be6d3b0@nixpkgs.nixlore.dev>
In-Reply-To: <259282@nixpkgs.nixlore.dev>
References: <259282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259282/commits/a85e9be6d3b010203b68190ee8c77fc5bc11dcdb
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/extensions/copy-emoji/default.nix   | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/desktops/gnome/extensions/copy-emoji/default.nix

diff --git a/pkgs/desktops/gnome/extensions/copy-emoji/default.nix b/pkgs/desktops/gnome/extensions/copy-emoji/default.nix
new file mode 100644
index 000000000000..ffbfc89e811d
--- /dev/null
+++ b/pkgs/desktops/gnome/extensions/copy-emoji/default.nix
@@ -0,0 +1,41 @@
+{ lib, stdenv, fetchFromGitHub, glib, gettext }:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-shell-extension-emoji-copy";
+  version = "v0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "FelipeFTN";
+    repo = "emoji-copy";
+    rev = version;
+    sha256 = "sha256-sD/xlNrs2ntI7KaPMopT5CnFyuXd9ZKuKPNQYgiho0U=";
+  };
+
+  passthru = {
+    extensionUuid = "emoji-copy@felipeftn";
+    extensionPortalSlug = "emoji-copy";
+  };
+
+  nativeBuildInputs = [ glib ];
+
+  buildPhase = ''
+    runHook preBuild
+    glib-compile-schemas "./emoji-copy@felipeftn/schemas"
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/gnome-shell/extensions
+    cp -r "emoji-copy@felipeftn" $out/share/gnome-shell/extensions
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description =
+      "Emoji copy is a versatile extension designed to simplify emoji selection and clipboard management. ";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ KiaraGrouwstra ];
+    homepage = "https://github.com/FelipeFTN/emoji-copy";
+  };
+}
