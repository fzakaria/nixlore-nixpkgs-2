From: "Ivan Malison" <IvanMalison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vncviewer: init
Date: Sun, 25 Jul 2021 08:11:40 +0000
Message-ID: <131441.patch.0e5a0a8261f2@nixpkgs.nixlore.dev>
In-Reply-To: <131441@nixpkgs.nixlore.dev>
References: <131441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131441/commits/0e5a0a8261f2a318475f715e8bddd416ad5ff11b
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/vncviewer/default.nix | 25 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/tools/admin/vncviewer/default.nix

diff --git a/pkgs/tools/admin/vncviewer/default.nix b/pkgs/tools/admin/vncviewer/default.nix
new file mode 100644
index 000000000000..40c5ba5a537b
--- /dev/null
+++ b/pkgs/tools/admin/vncviewer/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchurl, autoPatchelfHook, patchelf, xorg, lib }:
+
+stdenv.mkDerivation rec {
+  name = "vncviewer";
+  src = fetchurl {
+    url = "https://www.realvnc.com/download/file/viewer.files/VNC-Viewer-6.21.406-Linux-x64";
+    sha256 = "c34178d4f29a8968feecf4dc1bd5d9449a53a227197a28a31aa6ed9f64cb99cc";
+  };
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  buildInputs = [ xorg.libX11 xorg.libXext ];
+
+  installPhase = ''
+    install -m755 -D ${src} $out/bin/vncviewer
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.realvnc.com/en/connect/download/viewer/";
+    description = "VNCViewer";
+    maintainers = with maintainers; [ imalison ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 12493bfd4c23..98ab20824d61 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10086,6 +10086,8 @@ in
 
   vncdo = with python3Packages; toPythonApplication vncdo;
 
+  vncviewer = callPackage ../tools/admin/vncviewer/default.nix { };
+
   volumeicon = callPackage ../tools/audio/volumeicon { };
 
   waf = callPackage ../development/tools/build-managers/waf { python = python3; };
