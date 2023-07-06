From: "PowerUser64" <blake@blakenorth.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x42-mtc: init at v0.2.3
Date: Thu, 06 Jul 2023 10:29:56 +0000
Message-ID: <241881.patch.46227864e21e@nixpkgs.nixlore.dev>
In-Reply-To: <241881@nixpkgs.nixlore.dev>
References: <241881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241881/commits/46227864e21ebfdaf53d53507e2fc544a0b7bc1a
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/x42-mtc/default.nix | 30 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/applications/audio/x42-mtc/default.nix

diff --git a/pkgs/applications/audio/x42-mtc/default.nix b/pkgs/applications/audio/x42-mtc/default.nix
new file mode 100644
index 000000000000..9cb8b83d4835
--- /dev/null
+++ b/pkgs/applications/audio/x42-mtc/default.nix
@@ -0,0 +1,30 @@
+{ lib, stdenv, fetchFromGitHub, pkg-config, lv2 }:
+
+stdenv.mkDerivation rec {
+  pname = "x42-mtc";
+  version = "0.2.3";
+
+  src = fetchFromGitHub {
+    owner = "x42";
+    repo = "mtc.lv2";
+    rev = "v${version}";
+    sha256 = "sha256-LTHLlpANr+KNxMRejPgNP4BpVLEEFUQmZBVNVPBhWdQ=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ lv2 ];
+
+  makeFlags = [
+    "PREFIX=$(out)"
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "MIDI Timecode Generator lv2 plugin by Robin Gareus.";
+    homepage = "https://x42-plugins.com/x42/x42-midi-timecode-generator";
+    maintainers = with maintainers; [ PowerUser64 ];
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eccf0a95f4e1..43917536401d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35881,6 +35881,8 @@ with pkgs;
 
   x42-gmsynth = callPackage ../applications/audio/x42-gmsynth { };
 
+  x42-mtc = callPackage ../applications/audio/x42-mtc { };
+
   x42-plugins = callPackage ../applications/audio/x42-plugins { };
 
   xannotate = callPackage ../tools/X11/xannotate { };
