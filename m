From: =?utf-8?q?Samuel_Gr=C3=A4fenstein?= <git@samuelgrf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.youtube-quality: init at unstable-2020-02-11
Date: Wed, 02 Sep 2020 23:01:21 +0000
Message-ID: <96983.patch.b15c45f1d7e2@nixpkgs.nixlore.dev>
In-Reply-To: <96983@nixpkgs.nixlore.dev>
References: <96983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96983/commits/b15c45f1d7e271f763b4d77519413061a6d841e8
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/mpv/scripts/youtube-quality.nix     | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/applications/video/mpv/scripts/youtube-quality.nix

diff --git a/pkgs/applications/video/mpv/scripts/youtube-quality.nix b/pkgs/applications/video/mpv/scripts/youtube-quality.nix
new file mode 100644
index 000000000000..b12037515111
--- /dev/null
+++ b/pkgs/applications/video/mpv/scripts/youtube-quality.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchFromGitHub, mpv-unwrapped }:
+
+# Usage: `pkgs.mpv.override { scripts = [ pkgs.mpvScripts.youtube-quality ]; }`
+stdenv.mkDerivation rec {
+  pname = "mpv-youtube-quality";
+  version = "unstable-2020-02-11";
+
+  src = fetchFromGitHub {
+    owner = "jgreco";
+    repo = pname;
+    rev = "1f8c31457459ffc28cd1c3f3c2235a53efad7148";
+    sha256 = "09z6dkypg0ajvlx02270p3zmax58c0pkqkh6kh8gy2mhs3r4z0xy";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -D youtube-quality.lua $out/share/mpv/scripts/youtube-quality.lua
+    runHook postInstall
+  '';
+
+  passthru.scriptName = "youtube-quality.lua";
+
+  meta = with stdenv.lib; {
+    description = "mpv script for changing YouTube video quality (ytdl-format) on the fly";
+    inherit (src.meta) homepage;
+    inherit (mpv-unwrapped.meta) platforms;
+    maintainers = with maintainers; [ samuelgrf ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8a8b014d912b..3e64b9bdf799 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21884,6 +21884,7 @@ in
     mpris = callPackage ../applications/video/mpv/scripts/mpris.nix {};
     simple-mpv-webui = callPackage ../applications/video/mpv/scripts/simple-mpv-webui.nix {};
     sponsorblock = callPackage ../applications/video/mpv/scripts/sponsorblock.nix {};
+    youtube-quality = callPackage ../applications/video/mpv/scripts/youtube-quality.nix {};
   };
 
   mrpeach = callPackage ../applications/audio/pd-plugins/mrpeach { };
