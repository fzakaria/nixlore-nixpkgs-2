From: "Dustin Frisch" <fooker@lab.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] studio-link: init at 21.0.7
Date: Fri, 27 Jan 2023 20:03:34 +0000
Message-ID: <213010.patch.c6fa4e7e6b7b@nixpkgs.nixlore.dev>
In-Reply-To: <213010@nixpkgs.nixlore.dev>
References: <213010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213010/commits/c6fa4e7e6b7b9fba9ece630ed6c36cee13ccf0ad
X-GitHub-Login: fooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/studio-link/default.nix             | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/applications/audio/studio-link/default.nix

diff --git a/pkgs/applications/audio/studio-link/default.nix b/pkgs/applications/audio/studio-link/default.nix
new file mode 100644
index 000000000000..27f01dd16226
--- /dev/null
+++ b/pkgs/applications/audio/studio-link/default.nix
@@ -0,0 +1,34 @@
+{ stdenv
+, fetchurl
+, pulseaudio
+, zlib
+, alsaLib
+, autoPatchelfHook
+, lib
+}:
+
+stdenv.mkDerivation rec {
+  name = "studio-link-${version}";
+  version = "21.07.0";
+
+  src = fetchurl {
+    url = "https://download.studio.link/releases/v${version}-stable/linux/studio-link-standalone-v${version}.tar.gz";
+    sha256 = "sha256-4CkijAlenhht8tyk3nBULaBPE0GBf6DVII699/RmmWI=";
+  };
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+  buildInputs = [ pulseaudio zlib alsaLib ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    install -D -m755 studio-link-standalone-v* $out/bin/studio-link
+  '';
+
+  meta = with lib; {
+    homepage = "https://studio.link";
+    description = "High quality Audio-over-IP Connections";
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ fooker ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1f221a2ea605..bb0e30cb9bd3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5447,6 +5447,8 @@ with pkgs;
 
   step-cli = callPackage ../tools/security/step-cli { };
 
+  studio-link = callPackage ../applications/audio/studio-link { };
+
   string-machine = callPackage ../applications/audio/string-machine { };
 
   stripe-cli = callPackage ../tools/admin/stripe-cli {
