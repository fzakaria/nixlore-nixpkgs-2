From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] advanced-rest-client: init at 17.0.9
Date: Mon, 07 Aug 2023 04:53:51 +0000
Message-ID: <247651.patch.7dfc6224fabe@nixpkgs.nixlore.dev>
In-Reply-To: <247651@nixpkgs.nixlore.dev>
References: <247651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247651/commits/7dfc6224fabe9254db7e15def49c43edd2851961
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ad/advanced-rest-client/package.nix       | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ad/advanced-rest-client/package.nix

diff --git a/pkgs/by-name/ad/advanced-rest-client/package.nix b/pkgs/by-name/ad/advanced-rest-client/package.nix
new file mode 100644
index 000000000000..0b4475eb2be0
--- /dev/null
+++ b/pkgs/by-name/ad/advanced-rest-client/package.nix
@@ -0,0 +1,38 @@
+{ lib, appimageTools, makeDesktopItem, fetchurl }:
+let
+  pname = "advanced-rest-client";
+  desktopItem = makeDesktopItem {
+    name = pname;
+    desktopName = pname;
+    comment = "An API consumption tool for developers";
+    exec = pname;
+  };
+in
+appimageTools.wrapType2 rec {
+  inherit pname;
+  version = "17.0.9";
+
+  src = fetchurl {
+    url = "https://github.com/advanced-rest-client/arc-electron/releases/download/v${version}/arc-linux-${version}-x86_64.AppImage";
+    hash = "sha256-BGHrhv+tfuczlkpSfBuF4GFURU9lVjHXvvXqWxEVd9U=";
+  };
+
+  appimageContents = appimageTools.extractType2 { inherit pname version src; };
+
+  extraInstallCommands = ''
+    mkdir -p $out/share
+    cp -rt $out/share ${desktopItem}/share/applications
+    chmod -R +w $out/share
+    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/${pname}.desktop \
+      --replace 'Exec=AppRun' 'Exec=${pname}'
+  '';
+
+  meta = {
+    description = "Advanced REST Client - Desktop application";
+    homepage = "https://www.advancedrestclient.com/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kashw2 ];
+    platforms = lib.platforms.linux;
+  };
+}
