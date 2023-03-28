From: "sotommi" <tomas.sopko@me.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_Pridanie_bal=C3=ADka_curo-ui?=
Date: Tue, 28 Mar 2023 21:20:22 +0000
Message-ID: <223633.patch.1cee4df91686@nixpkgs.nixlore.dev>
In-Reply-To: <223633@nixpkgs.nixlore.dev>
References: <223633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223633/commits/1cee4df91686e1874cb17fd162a9ee048b976ffc
X-GitHub-Login: sotommi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/medicine/curo-ui/default.nix      | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/applications/science/medicine/curo-ui/default.nix

diff --git a/pkgs/applications/science/medicine/curo-ui/default.nix b/pkgs/applications/science/medicine/curo-ui/default.nix
new file mode 100644
index 000000000000..406ab50c0dbd
--- /dev/null
+++ b/pkgs/applications/science/medicine/curo-ui/default.nix
@@ -0,0 +1,39 @@
+{ lib, appimageTools, fetchurl }:
+
+let
+  pname = "curo-ui";
+  version = "6.3.23";
+
+  src = fetchurl {
+    url = "https://dl.curo.sk/curoapp/${pname}-x86_64.AppImage";
+    sha256 = "1wkxck4ssblx4dp3hningrr4gkzn947321w2m8wx3173n5vmdhmg";
+  };
+
+  appimageContents = appimageTools.extractType2 {
+    inherit pname version src;
+  };
+
+in 
+appimageTools.wrapType2 {
+  inherit pname version src;
+  
+  extraInstallCommands = ''
+    mv $out/bin/${pname}-${version} $out/bin/${pname}
+    install -m 444 -D ${appimageContents}/curo.desktop $out/share/applications/curo.desktop
+    install -m 444 -D ${appimageContents}/curo.png $out/share/icons/hicolor/512x512/apps/curo.png
+    substituteInPlace $out/share/applications/curo.desktop \
+      --replace 'Exec=AppRun' 'Exec=${pname}'
+  '';
+
+  meta = with lib; {
+    description = "Healthcare information system Curo.";
+    longDescription = ''
+      Curo UI is a healthcare information system designed for the needs of healthcare facilities. Obtain an additional assistant at your clinic. Less administration when managing your clinic. Curo is appreciated by doctors and nurses alike. Curo helps you focus on patients and their treatment.
+    '';
+    homepage = "https://www.curo.sk/";
+    downloadPage = "https://www.curo.sk/l/ui";
+    maintainers = with maintainers; [ sotommi ];
+    license = licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+  };
+}
