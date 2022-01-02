From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nymphcast: init at 0.1-rc0
Date: Sun, 02 Jan 2022 19:52:18 +0000
Message-ID: <153249.patch.4b6e75528b6d@nixpkgs.nixlore.dev>
In-Reply-To: <153249@nixpkgs.nixlore.dev>
References: <153249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153249/commits/4b6e75528b6d5a46f64c4d05feaa4a07486e1208
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nymphcast/default.nix | 41 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/servers/nymphcast/default.nix

diff --git a/pkgs/servers/nymphcast/default.nix b/pkgs/servers/nymphcast/default.nix
new file mode 100644
index 000000000000..860d1cbf5cdd
--- /dev/null
+++ b/pkgs/servers/nymphcast/default.nix
@@ -0,0 +1,41 @@
+{ stdenv, lib, fetchFromGitHub, nymphrpc, libnymphcast, ffmpeg, SDL2, SDL2_image, poco, freetype, freeimage, rapidjson, pkg-config, libvlc, curl, alsa-lib }:
+
+stdenv.mkDerivation rec {
+  pname = "NymphCast";
+  version = "0.1-rc0";
+
+  src = fetchFromGitHub {
+    owner = "MayaPosch";
+    repo = "NymphCast";
+    rev = "v${version}";
+    sha256 = "sha256-zvJXl4fHM9vHJWYFP97+7I30gOuKZPwNZVnJhQMhh14=";
+  };
+
+  sourceRoot = "source/src/server";
+
+  installFlags = [ "CONFDIR=${placeholder "out"}/etc" "PREFIX=${placeholder "out"}" ];
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    alsa-lib
+    nymphrpc
+    libnymphcast
+    ffmpeg
+    SDL2
+    SDL2_image
+    poco
+    freetype
+    freeimage
+    rapidjson
+    libvlc
+    curl
+  ];
+
+  meta = with lib; {
+    description = "A software solution which turns your choice of Linux-capable hardware into an audio and video source for a television or powered speakers";
+    homepage = "http://nyanko.ws/nymphcast.php";
+    license = with licenses; [ bsd3 ];
+    maintainers = with maintainers; [ aanderse ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4a3ca7e764da..11056c440ee0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7304,6 +7304,8 @@ with pkgs;
 
   np2kai = callPackage ../misc/emulators/np2kai { };
 
+  nymphcast = callPackage ../servers/nymphcast { };
+
   openipmi = callPackage ../tools/system/openipmi { };
 
   ox = callPackage ../applications/editors/ox { };
