From: =?utf-8?q?Niels_Kristian_Lysh=C3=B8j_Jensen?= <n@nk.je>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsmixer: init at 0.5.5
Date: Sun, 25 Jul 2021 20:45:53 +0000
Message-ID: <131520.patch.650514a5ca45@nixpkgs.nixlore.dev>
In-Reply-To: <131520@nixpkgs.nixlore.dev>
References: <131520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131520/commits/650514a5ca457a60dc79968f0364d949d4e426ba
X-GitHub-Login: NKJe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/rsmixer/default.nix | 35 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/applications/audio/rsmixer/default.nix

diff --git a/pkgs/applications/audio/rsmixer/default.nix b/pkgs/applications/audio/rsmixer/default.nix
new file mode 100644
index 000000000000..23c9630083ad
--- /dev/null
+++ b/pkgs/applications/audio/rsmixer/default.nix
@@ -0,0 +1,35 @@
+{ lib, rustPlatform, fetchFromGitHub, libpulseaudio, makeWrapper }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "rsmixer";
+  version = "0.5.5";
+
+  src = fetchFromGitHub {
+    owner = "jantap";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "HvmX3GCMExkQ74OGiYsDlsNfJk+i258A5seNy3e+wCw=";
+  };
+
+  cargoLock.lockFile = "${src}/Cargo.lock";
+
+  buildInputs = [ libpulseaudio ];
+  nativeBuildInputs = [ makeWrapper ];
+
+  preFixup = ''
+    wrapProgram $out/bin/rsmixer --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libpulseaudio ]}"
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    $out/bin/rsmixer --help
+  '';
+
+  meta = with lib; {
+    description = "A PulseAudio volume mixer written in rust";
+    homepage = "https://github.com/jantap/rsmixer";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ nkje ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 80eebdeb35f8..e6e7e8b53cd0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8565,6 +8565,8 @@ in
 
   rsibreak = libsForQt5.callPackage ../applications/misc/rsibreak { };
 
+  rsmixer = callPackage ../applications/audio/rsmixer { };
+
   rss-bridge-cli = callPackage ../applications/misc/rss-bridge-cli { };
 
   rss2email = callPackage ../applications/networking/feedreaders/rss2email {
