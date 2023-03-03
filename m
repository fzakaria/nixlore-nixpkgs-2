From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] mpvScripts.seekTo: init at unstable-2022-10-02
Date: Fri, 03 Mar 2023 12:35:20 +0000
Message-ID: <219349.patch.19abbaa2d6d1@nixpkgs.nixlore.dev>
In-Reply-To: <219349@nixpkgs.nixlore.dev>
References: <219349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219349/commits/19abbaa2d6d1fa6d8605d2c7f6c869ccefa6a873
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/mpv/scripts/seek-to.nix             | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/applications/video/mpv/scripts/seek-to.nix

diff --git a/pkgs/applications/video/mpv/scripts/seek-to.nix b/pkgs/applications/video/mpv/scripts/seek-to.nix
new file mode 100644
index 000000000000..ebed3498c060
--- /dev/null
+++ b/pkgs/applications/video/mpv/scripts/seek-to.nix
@@ -0,0 +1,35 @@
+{ lib
+, stdenvNoCC
+, fetchFromGitHub
+}:
+
+let
+  src = fetchFromGitHub {
+    owner = "occivink";
+    repo = "mpv-scripts";
+    rev = "af360f332897dda907644480f785336bc93facf1";
+    hash = "sha256-KdCrUkJpbxxqmyUHksVVc8KdMn8ivJeUA2eerFZfEE8=";
+  };
+  version = "unstable-2022-10-02";
+in
+
+# Usage: `pkgs.mpv.override { scripts = [ pkgs.mpvScripts.seekTo ]; }`
+stdenvNoCC.mkDerivation {
+  pname = "mpv_seek-to";
+  passthru.scriptName = "seek-to.lua";
+  inherit version src;
+
+  dontBuild = true;
+  installPhase = ''
+    mkdir -p $out/share/mpv/scripts
+    cp -r scripts/seek-to.lua $out/share/mpv/scripts/
+  '';
+
+  meta = with lib; {
+    description = "Mpv script for seeking to a specific position";
+    homepage = "https://github.com/occivink/mpv-scripts";
+    license = licenses.unlicense;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ nicoo ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 261872100c73..3b0945e2511a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32221,6 +32221,7 @@ with pkgs;
     mpris = callPackage ../applications/video/mpv/scripts/mpris.nix { };
     mpv-playlistmanager = callPackage ../applications/video/mpv/scripts/mpv-playlistmanager.nix { };
     mpvacious = callPackage ../applications/video/mpv/scripts/mpvacious.nix { };
+    seekTo = callPackage ../applications/video/mpv/scripts/seek-to.nix {};
     simple-mpv-webui = callPackage ../applications/video/mpv/scripts/simple-mpv-webui.nix { };
     sponsorblock = callPackage ../applications/video/mpv/scripts/sponsorblock.nix { };
     thumbnail = callPackage ../applications/video/mpv/scripts/thumbnail.nix { };
