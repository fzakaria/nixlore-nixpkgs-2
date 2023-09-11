From: "Pavel Sobolev" <paveloom@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fopnu: init at 1.67
Date: Mon, 11 Sep 2023 10:21:40 +0000
Message-ID: <254533.patch.39e724960e5e@nixpkgs.nixlore.dev>
In-Reply-To: <254533@nixpkgs.nixlore.dev>
References: <254533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254533/commits/39e724960e5e139e8dbb1c702449527589a73212
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fopnu/package.nix | 54 +++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/fo/fopnu/package.nix

diff --git a/pkgs/by-name/fo/fopnu/package.nix b/pkgs/by-name/fo/fopnu/package.nix
new file mode 100644
index 000000000000..db2a9a89a9b7
--- /dev/null
+++ b/pkgs/by-name/fo/fopnu/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+
+  autoPatchelfHook,
+  wrapGAppsHook3,
+
+  dbus-glib,
+  gtk3,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "fopnu";
+  version = "1.67";
+
+  src = fetchurl {
+    url = "https://download2.fopnu.com/download/fopnu-${version}-1.x86_64.manualinstall.tar.gz";
+    hash = "sha256-O8wmf+/moIZlxZfqozftWEABQR0qPbw41erCxfmV3Mc=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    dbus-glib
+    gtk3
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D -m 0755 fopnu -t $out/bin
+    install -D -m 0444 fopnu.desktop -t $out/share/applications
+    install -D -m 0444 fopnu.png -t $out/share/icons/hicolor/48x48/apps
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "P2P file sharing system";
+    homepage = "https://fopnu.com";
+    license = licenses.unfree;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    mainProgram = "fopnu";
+    maintainers = with maintainers; [ paveloom ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
