From: "jason" <jason@glottologist.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lens: init at 4.2.4
Date: Mon, 17 May 2021 12:24:10 +0000
Message-ID: <123358.patch.b43f404cd495@nixpkgs.nixlore.dev>
In-Reply-To: <123358@nixpkgs.nixlore.dev>
References: <123358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123358/commits/b43f404cd4956df4d582c21a9ed157fc4e393a77
X-GitHub-Login: glottologist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/lens/default.nix | 38 ++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/applications/editors/lens/default.nix

diff --git a/pkgs/applications/editors/lens/default.nix b/pkgs/applications/editors/lens/default.nix
new file mode 100644
index 000000000000..9ef4b8920ce2
--- /dev/null
+++ b/pkgs/applications/editors/lens/default.nix
@@ -0,0 +1,38 @@
+{ lib, fetchurl, appimageTools, imagemagick}:
+
+let
+  pname = "lens";
+  version = "4.2.4";
+  name = "${pname}-${version}";
+
+  src = fetchurl {
+    url = "https://github.com/${pname}app/${pname}/releases/download/v${version}/${pname}-${version}-x86_64.AppImage";
+    sha512 = "a51BIWh5qa98NcF5PVB8ULiVxTprhNJG/iAQZ5ZDHjTMgTnwL3EfjqvvrZn9ybIbme6aTSGRR/tN2pzaZ823Yg==";
+  };
+
+
+  appimageContents = appimageTools.extractType2 {
+    inherit name src;
+  };
+in appimageTools.wrapType2 rec {
+  inherit name src;
+
+  extraInstallCommands = ''
+    mv $out/bin/${name} $out/bin/${pname}
+    install -m 444 -D ${appimageContents}/lens $out/share/applications/lens.desktop
+    install -m 444 -D ${appimageContents}/lens.png $out/share/icons/hicolor/1024x1024/apps/lens.png
+    ${imagemagick}/bin/convert ${appimageContents}/lens.png -resize 512x512 lens_512.png
+    install -m 444 -D lens_512.png $out/share/icons/hicolor/512x512/apps/lens.png
+    substituteInPlace $out/share/applications/lens.desktop \
+      --replace 'Exec=AppRun' 'Exec=${pname}'
+  '';
+
+  meta = with lib; {
+    description = "Kubernetes Lens Client";
+    homepage = "https://www.k8slens.dev";
+    license = licenses.mit;
+    maintainers = with maintainers; [ glottologist ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
+
