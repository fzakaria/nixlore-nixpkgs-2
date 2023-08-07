From: "Red Star Over Earth" <rs0vere@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icalingua-plus-plus: init at 2.9.21
Date: Mon, 07 Aug 2023 09:53:57 +0000
Message-ID: <247702.patch.bd9341e29083@nixpkgs.nixlore.dev>
In-Reply-To: <247702@nixpkgs.nixlore.dev>
References: <247702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247702/commits/bd9341e290834d53f6dff72272d42e1013fac7a0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../icalingua-plus-plus/default.nix           | 61 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/icalingua-plus-plus/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/icalingua-plus-plus/default.nix b/pkgs/applications/networking/instant-messengers/icalingua-plus-plus/default.nix
new file mode 100644
index 000000000000..78f9dc8bfbc5
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/icalingua-plus-plus/default.nix
@@ -0,0 +1,61 @@
+{ lib
+, stdenv
+, fetchurl
+, appimageTools
+, electron
+, makeWrapper
+, nix-update-script
+}:
+
+let
+  version = "2.9.21";
+  srcs = {
+    x86_64-linux = fetchurl {
+      url = "https://github.com/Icalingua-plus-plus/Icalingua-plus-plus/releases/download/v${version}/Icalingua++-${version}.AppImage";
+      sha256 = "1cy0nhc81c3w2ki0a2bb5bc67m4kwx0j06033328a83nqa3blv8r";
+    };
+    aarch64-linux = fetchurl {
+      url = "https://github.com/Icalingua-plus-plus/Icalingua-plus-plus/releases/download/v${version}/Icalingua++-${version}-arm64.AppImage";
+      sha256 = "13b320srcim64faq87gknnwgp2kwllaxws41dq3swbkhkg2yqzn7";
+    };
+  };
+  src = srcs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+in
+stdenv.mkDerivation rec {
+  pname = "icalingua-plus-plus";
+  inherit version src;
+
+  appimageContents = appimageTools.extractType2 {
+    name = "${pname}-${version}";
+    inherit src;
+  };
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin $out/share/${pname} $out/share/applications
+    cp -a ${appimageContents}/{locales,resources} $out/share/${pname}
+    cp -a ${appimageContents}/icalingua.desktop $out/share/applications/${pname}.desktop
+    cp -a ${appimageContents}/usr/share/icons $out/share
+    substituteInPlace $out/share/applications/${pname}.desktop \
+      --replace 'Exec=AppRun' 'Exec=${pname}'
+    makeWrapper ${electron}/bin/electron $out/bin/${pname} \
+      --add-flags $out/share/${pname}/resources/app.asar
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    homepage = "https://github.com/Icalingua-plus-plus/Icalingua-plus-plus";
+    description = "A client for QQ and more";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ rs0vere ];
+    platforms = [ "x86_64-linux" "aarch64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d337d9f574da..e2f5a27891ba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33286,6 +33286,8 @@ with pkgs;
 
   iamb = callPackage ../applications/networking/instant-messengers/iamb { };
 
+  icalingua-plus-plus = callPackage ../applications/networking/instant-messengers/icalingua-plus-plus { };
+
   mblaze = callPackage ../applications/networking/mailreaders/mblaze { };
 
   mbrola = callPackage ../applications/audio/mbrola { };
