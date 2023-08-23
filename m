From: "PowerUser64" <blake@blakenorth.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audio-bridge: init at 2023-08-22
Date: Wed, 23 Aug 2023 07:27:29 +0000
Message-ID: <250919.patch.aa2aeac64cd6@nixpkgs.nixlore.dev>
In-Reply-To: <250919@nixpkgs.nixlore.dev>
References: <250919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250919/commits/aa2aeac64cd61cabfca3ef19e7b74bd67093ff05
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/audio-bridge/default.nix            | 42 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/applications/audio/audio-bridge/default.nix

diff --git a/pkgs/applications/audio/audio-bridge/default.nix b/pkgs/applications/audio/audio-bridge/default.nix
new file mode 100644
index 0000000000000..0849a44735530
--- /dev/null
+++ b/pkgs/applications/audio/audio-bridge/default.nix
@@ -0,0 +1,42 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, alsa-lib
+, libjack2
+, cmake
+, lv2
+, pkg-config
+, tree
+}:
+
+stdenv.mkDerivation rec {
+  pname = "audio-bridge";
+  version = "2023-08-22";
+
+  src = fetchFromGitHub {
+    owner = "falkTX";
+    repo = pname;
+    rev = "b85ef510dfca27e48fb7c86030b0ad854aaf63f3";
+    hash = "sha256-mVIJT7v85JM6qJVBwdAWINlX1kOYJfos03mf+W7qipY=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ cmake pkg-config tree];
+  buildInputs = [ alsa-lib libjack2 lv2 cmake ];
+
+  installPhase = ''
+  mkdir -p "$out"/{bin,lib/lv2}
+  cp -r audio-bridge.lv2 "$out"/lib/lv2
+  cp jack-audio-bridge "$out"/bin
+  '';
+
+  # enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "Connect additional ALSA devices to JACK";
+    homepage = "https://github.com/falkTX/audio-bridge";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ PowerUser64 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f78fa15ee7b45..24e896edd2e4e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1642,6 +1642,8 @@ with pkgs;
 
   audible-cli = callPackage ../tools/misc/audible-cli { };
 
+  audio-bridge = callPackage ../applications/audio/audio-bridge { };
+
   audiobookshelf = callPackage ../servers/audiobookshelf { };
 
   auditwheel = callPackage ../tools/package-management/auditwheel { };
