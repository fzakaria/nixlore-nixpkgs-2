From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] master_me: init at unstable-2022-09-28
Date: Wed, 28 Sep 2022 17:02:07 +0000
Message-ID: <193364.patch.1c11077b5c4c@nixpkgs.nixlore.dev>
In-Reply-To: <193364@nixpkgs.nixlore.dev>
References: <193364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193364/commits/1c11077b5c4ce8e88e655d7770fbfebc3ac2ff92
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are releases out, but they require
https://github.com/jpcima/faustpp, which is not in nixpkgs yet.
See: https://github.com/trummerschlunk/master_me/issues/91#issuecomment-1260727551
---
 pkgs/applications/audio/master_me/default.nix | 40 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/applications/audio/master_me/default.nix

diff --git a/pkgs/applications/audio/master_me/default.nix b/pkgs/applications/audio/master_me/default.nix
new file mode 100644
index 000000000000..372396a2629a
--- /dev/null
+++ b/pkgs/applications/audio/master_me/default.nix
@@ -0,0 +1,40 @@
+{ lib, stdenv, fetchFromGitHub, libGL, libX11, libXext, libXrandr, pkg-config, python3 }:
+
+stdenv.mkDerivation rec {
+  pname = "master_me";
+  # see: https://github.com/trummerschlunk/master_me/issues/91#issuecomment-1260727551
+  version = "unstable-2022-09-28";
+
+  src = fetchFromGitHub {
+    owner = "trummerschlunk";
+    repo = "master_me";
+    rev = "be4b5f2f8c27735464def91121368f9167aee119";
+    sha256 = "sha256-/aMYi4Nt3k54GW2YdcautiY5sPnKdaQJcnWAv9loapI=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    libGL libX11 libXext libXrandr
+  ];
+
+  postPatch = ''
+    patchShebangs ./dpf/utils/
+    substituteInPlace ./dpf/utils/res2c.py \
+    --replace '/usr/bin/env python3' ${python3.interpreter}
+
+  '';
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/trummerschlunk/master_me";
+    description = "automatic mastering plugin for live streaming, podcasts and internet radio.";
+    maintainers = [ maintainers.magnetophon ];
+    platforms = platforms.all;
+    license = licenses.gpl3Plus;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 670af1827a5b..2ba4ac6a8121 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26669,6 +26669,8 @@ with pkgs;
 
   masterpdfeditor4 = libsForQt5.callPackage ../applications/misc/masterpdfeditor4 { };
 
+  master_me = callPackage ../applications/audio/master_me { };
+
   foxitreader = libsForQt512.callPackage ../applications/misc/foxitreader { };
 
   pdfstudio = import ../applications/misc/pdfstudio {
