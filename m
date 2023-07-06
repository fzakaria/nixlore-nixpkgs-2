From: "PowerUser64" <blake@blakenorth.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x42-mclk: init at v0.2.3
Date: Thu, 06 Jul 2023 10:12:37 +0000
Message-ID: <241874.patch.45235fe2df8d@nixpkgs.nixlore.dev>
In-Reply-To: <241874@nixpkgs.nixlore.dev>
References: <241874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241874/commits/45235fe2df8d886a8388277b5dd2340b3960dde8
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/x42-mclk/default.nix | 30 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/applications/audio/x42-mclk/default.nix

diff --git a/pkgs/applications/audio/x42-mclk/default.nix b/pkgs/applications/audio/x42-mclk/default.nix
new file mode 100644
index 000000000000..d1a6c16ab2bf
--- /dev/null
+++ b/pkgs/applications/audio/x42-mclk/default.nix
@@ -0,0 +1,30 @@
+{ lib, stdenv, fetchFromGitHub, pkg-config, lv2 }:
+
+stdenv.mkDerivation rec {
+  pname = "x42-mclk";
+  version = "0.2.3";
+
+  src = fetchFromGitHub {
+    owner = "x42";
+    repo = "mclk.lv2";
+    rev = "v${version}";
+    sha256 = "sha256-lXPurjFsvizXVsPYHYGhoBYCtuswnPlDJSB4z02SQVc=";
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
+    description = "MIDI Clock Generator lv2 plugin by Robin Gareus.";
+    homepage = "https://x42-plugins.com/x42/x42-midi-clock-generator";
+    maintainers = with maintainers; [ PowerUser64 ];
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eccf0a95f4e1..da46f6fce391 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35881,6 +35881,8 @@ with pkgs;
 
   x42-gmsynth = callPackage ../applications/audio/x42-gmsynth { };
 
+  x42-mclk = callPackage ../applications/audio/x42-mclk { };
+
   x42-plugins = callPackage ../applications/audio/x42-plugins { };
 
   xannotate = callPackage ../tools/X11/xannotate { };
