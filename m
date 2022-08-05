From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vosk-api: init at 0.3.43
Date: Fri, 05 Aug 2022 13:10:28 +0000
Message-ID: <185255.patch.303c9a46c1f0@nixpkgs.nixlore.dev>
In-Reply-To: <185255@nixpkgs.nixlore.dev>
References: <185255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185255/commits/303c9a46c1f0aea83f3cb571fb0b8b9343767107
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Reuben Steenekamp <reuben.steenekamp@gmail.com>
---
 pkgs/tools/audio/vosk-api/default.nix | 61 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/tools/audio/vosk-api/default.nix

diff --git a/pkgs/tools/audio/vosk-api/default.nix b/pkgs/tools/audio/vosk-api/default.nix
new file mode 100644
index 000000000000..33cb60b73f49
--- /dev/null
+++ b/pkgs/tools/audio/vosk-api/default.nix
@@ -0,0 +1,61 @@
+{ stdenv
+, fetchFromGitHub
+, fetchpatch
+, cmake
+, kaldi
+, openblas
+, python3
+, lib
+}:
+
+stdenv.mkDerivation rec {
+  name = "vosk-api";
+  version = "0.3.43";
+
+  src = fetchFromGitHub {
+    owner = "alphacep";
+    repo = "vosk-api";
+    rev = "v${version}";
+    sha256 = "SbCZx+G5q/W7CBVbmGZYf2ubhUJXtSTzaFAwQEJEt3Y=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    (kaldi.overrideAttrs (attrs: {
+      patches = attrs.patches or [ ] ++ [
+        # Vosk patches: https://github.com/kaldi-asr/kaldi/compare/master...alphacep:kaldi:vosk
+        # https://github.com/alphacep/vosk-api/issues/1082
+        (fetchpatch {
+          url = "https://github.com/kaldi-asr/kaldi/commit/1612ee9afa41e141061e53615fffa2a7cfdf94ac.patch";
+          sha256 = "owqmOIhh4ylR2mOBc9fxV0yrMVYtV4bobnvl2Quis2A=";
+        })
+        (fetchpatch {
+          url = "https://github.com/kaldi-asr/kaldi/commit/8f96991720beb0685fba15ffcea9ac89d33b8d23.patch";
+          sha256 = "IyFwezIdpfvvSRThJacb4spy9EZVDsRzvJlmglB/caw=";
+        })
+      ];
+    }))
+    openblas
+  ];
+
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS:BOOL=on"
+  ];
+
+  passthru = {
+    tests = {
+      python = python3.pkgs.vosk-python;
+    };
+  };
+
+  meta = with lib; {
+    description = "Offline speech recognition API";
+    homepage = "https://github.com/alphacep/vosk-api";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ jtojnar ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b942c9368456..b0306bf5d7d2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1319,6 +1319,8 @@ with pkgs;
 
   vopono = callPackage ../tools/networking/vopono { };
 
+  vosk-api = callPackage ../tools/audio/vosk-api { };
+
   winbox = callPackage ../tools/admin/winbox {
     wine = wineWowPackages.staging;
     use64 = true;
