From: "Viacheslav Lotsmanov" <lotsmanov89@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] midi-trigger: init at 0.0.4
Date: Mon, 18 Jul 2022 21:34:32 +0000
Message-ID: <182015.patch.17dfb88bbd74@nixpkgs.nixlore.dev>
In-Reply-To: <182015@nixpkgs.nixlore.dev>
References: <182015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182015/commits/17dfb88bbd7471015bf5c7a3c496e05d485ca4fb
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LV2 plugin which generates MIDI notes by detected audio signal peaks.

Tested on NixOS.

Also it’s tested that it successfully builds on MacOS in the CI:
https://github.com/unclechu/MIDI-Trigger/actions/runs/2693437043

Applied `nixfmt` to `pkgs/applications/audio/midi-trigger/default.nix`.
---
 .../audio/midi-trigger/default.nix            | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/applications/audio/midi-trigger/default.nix

diff --git a/pkgs/applications/audio/midi-trigger/default.nix b/pkgs/applications/audio/midi-trigger/default.nix
new file mode 100644
index 000000000000..924f280d6e34
--- /dev/null
+++ b/pkgs/applications/audio/midi-trigger/default.nix
@@ -0,0 +1,34 @@
+{ lib, stdenv, fetchFromGitHub, pkg-config, lv2 }:
+
+stdenv.mkDerivation rec {
+  pname = "midi-trigger";
+  version = "0.0.4";
+
+  src = fetchFromGitHub {
+    owner = "unclechu";
+    repo = "MIDI-Trigger";
+    rev = "v${version}";
+    sha256 = "sha256-tMnN8mTd6Bm46ZIDy0JPSVe77xCZws2XwQLQexDWPgU=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ lv2 ];
+
+  makeFlags = [
+    "CXX=cc"
+    "BUILD_DIR=."
+  ];
+
+  installPhase = ''
+    mkdir -p -- "$out/lib/lv2"
+    mv -- "$pname".lv2 "$out/lib/lv2"
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/unclechu/MIDI-Trigger";
+    description = "LV2 plugin which generates MIDI notes by detected audio signal peaks";
+    maintainers = with maintainers; [ unclechu ];
+    license = licenses.gpl3Only;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6c8af61fe2f2..b91b423a903b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1235,6 +1235,8 @@ with pkgs;
 
   midimonster = callPackage ../tools/audio/midimonster { };
 
+  midi-trigger = callPackage ../applications/audio/midi-trigger { };
+
   mprocs = callPackage ../tools/misc/mprocs { };
 
   nominatim = callPackage ../servers/nominatim { };
