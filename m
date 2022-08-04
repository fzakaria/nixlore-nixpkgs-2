From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] vosk-api: init at 0.3.45
Date: Thu, 04 Aug 2022 18:36:21 +0000
Message-ID: <185148.patch.56b73e0c8b64@nixpkgs.nixlore.dev>
In-Reply-To: <185148@nixpkgs.nixlore.dev>
References: <185148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185148/commits/56b73e0c8b6484d0446a22cfab4ddb899f4f0c6c
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Reuben Steenekamp <reuben.steenekamp@gmail.com>
---
 pkgs/tools/audio/vosk-api/default.nix | 72 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 +
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/tools/audio/vosk-api/default.nix

diff --git a/pkgs/tools/audio/vosk-api/default.nix b/pkgs/tools/audio/vosk-api/default.nix
new file mode 100644
index 000000000000..ba900da2e639
--- /dev/null
+++ b/pkgs/tools/audio/vosk-api/default.nix
@@ -0,0 +1,72 @@
+{ stdenv
+, fetchFromGitHub
+, fetchpatch2
+, cmake
+, kaldi
+, openblas
+, python3
+, lib
+}:
+
+let
+  tweakedDependencies = {
+    kaldi = kaldi.overrideAttrs (attrs: {
+      patches = attrs.patches or [ ] ++ [
+        # Vosk patches: https://github.com/kaldi-asr/kaldi/compare/master...alphacep:kaldi:vosk
+        # https://github.com/alphacep/vosk-api/issues/1082
+        # Expose raw lattice
+        (fetchpatch2 {
+          url = "https://github.com/kaldi-asr/kaldi/commit/dd629c862e7ff45ed9fe79c38dcb7c793549dc03.patch";
+          hash = "sha256-Wwn/FY7pi0sndt3esbFtU8k+MoHUluEVZ5jEq1/b7o8=";
+        })
+        # Allow alignment of the partial lattice without warnings
+        (fetchpatch2 {
+          url = "https://github.com/kaldi-asr/kaldi/commit/98155d8ae0a7f6b2f5d5ed33c07927aaefe96622.patch";
+          hash = "sha256-uWGKQeSNkvKdndc8jcbnOhxtzt2eiZKLluQPrtN5wf4=";
+        })
+      ];
+    });
+  };
+in
+let
+  # Shadow the original kaldi to prevent accidental use.
+  inherit (tweakedDependencies) kaldi;
+in
+stdenv.mkDerivation rec {
+  name = "vosk-api";
+  version = "0.3.45";
+
+  src = fetchFromGitHub {
+    owner = "alphacep";
+    repo = "vosk-api";
+    rev = "v${version}";
+    hash = "sha256-sa+rUJP0JvZo7YOFrWDEAuySlQJstOBnldz/LMiu/pk=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    kaldi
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
+    maintainers = with maintainers; [ ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 73ff9f5e1089..e208c2fff8a9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1778,6 +1778,8 @@ with pkgs;
 
   vopono = callPackage ../tools/networking/vopono { };
 
+  vosk-api = callPackage ../tools/audio/vosk-api { };
+
   winbox = callPackage ../tools/admin/winbox {
     wine = wineWowPackages.staging;
   };
