From: "Luna D. Dragon" <advaith.madhukar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Nuclear: Remove Package
Date: Mon, 25 Apr 2022 16:07:51 +0000
Message-ID: <170283.patch.a11c5ac12648@nixpkgs.nixlore.dev>
In-Reply-To: <170283@nixpkgs.nixlore.dev>
References: <170283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170283/commits/a11c5ac12648c6cda33f0894ffc5b5c194710a4d
X-GitHub-Login: Lunarequest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/nuclear/default.nix | 32 ---------------------
 pkgs/top-level/all-packages.nix             |  2 --
 2 files changed, 34 deletions(-)
 delete mode 100644 pkgs/applications/audio/nuclear/default.nix

diff --git a/pkgs/applications/audio/nuclear/default.nix b/pkgs/applications/audio/nuclear/default.nix
deleted file mode 100644
index e107f44cf6f1..000000000000
--- a/pkgs/applications/audio/nuclear/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ appimageTools, lib, fetchurl }:
-let
-  pname = "nuclear";
-  version = "0.6.6";
-  name = "${pname}-v${version}";
-
-  src = fetchurl {
-    url = "https://github.com/nukeop/nuclear/releases/download/v${version}/${name}.AppImage";
-    sha256 = "0c1335m76fv0wfbk07s8r6ln7zbmlqd66052gqfisakl8a1aafl6";
-  };
-
-  appimageContents = appimageTools.extract { inherit name src; };
-in appimageTools.wrapType2 {
-  inherit name src;
-
-  extraInstallCommands = ''
-    mv $out/bin/${name} $out/bin/${pname}
-
-    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
-    substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace 'Exec=AppRun' 'Exec=${pname}'
-    cp -r ${appimageContents}/usr/share/icons $out/share
-  '';
-
-  meta = with lib; {
-    description = "Streaming music player that finds free music for you";
-    homepage = "https://nuclear.js.org/";
-    license = licenses.agpl3Plus;
-    maintainers = [ maintainers.ivar ];
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3ca567f5980c..b6d3ff9e6b7e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24465,8 +24465,6 @@ with pkgs;
     noto-fonts-emoji-blob-bin
     noto-fonts-extra;
 
-  nuclear = callPackage ../applications/audio/nuclear { };
-
   nuclei = callPackage ../tools/security/nuclei { };
 
   nullmailer = callPackage ../servers/mail/nullmailer {
