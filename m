From: "Matt Melling" <mattmelling@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xnec2c: init at 4.4.12
Date: Sat, 10 Dec 2022 22:52:45 +0000
Message-ID: <205566.patch.14fa64feb0dd@nixpkgs.nixlore.dev>
In-Reply-To: <205566@nixpkgs.nixlore.dev>
References: <205566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205566/commits/14fa64feb0ddfef53107b7dc852f65df9b37c3ab
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/xnec2c/default.nix | 32 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/applications/radio/xnec2c/default.nix

diff --git a/pkgs/applications/radio/xnec2c/default.nix b/pkgs/applications/radio/xnec2c/default.nix
new file mode 100644
index 000000000000..2e9e8d70a92b
--- /dev/null
+++ b/pkgs/applications/radio/xnec2c/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, wrapGAppsHook
+, autoreconfHook
+, pkg-config
+, gtk3
+, which
+}:
+
+stdenv.mkDerivation rec {
+  pname = "xnec2c";
+  version = "4.4.12";
+
+  src = fetchFromGitHub {
+    owner = "KJ7LNW";
+    repo = "xnec2c";
+    rev = "v${version}";
+    sha256 = "sha256-1rgSVRmht2W0pKXqTU5BymLkm7MDspfAJXuPWSx07GY=";
+  };
+
+  nativeBuildInputs = [ pkg-config autoreconfHook wrapGAppsHook which ];
+  buildInputs = [ gtk3 ];
+
+  meta = with lib; {
+    description = "Fast multi-threaded electromagnetic simulator based on NEC2";
+    homepage = "https://www.xnec2c.org/";
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ melling ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3a13a4a8fa98..76119a4a4ef3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38183,4 +38183,6 @@ with pkgs;
   widevine-cdm = callPackage ../applications/networking/browsers/misc/widevine-cdm.nix { };
 
   alsa-scarlett-gui = callPackage ../applications/audio/alsa-scarlett-gui { };
+
+  xnec2c = callPackage ../applications/radio/xnec2c { };
 }
