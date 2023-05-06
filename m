From: "HaxSam" <haxsam@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] ani-cli: changes
Date: Sat, 06 May 2023 09:08:05 +0000
Message-ID: <230301.patch.41879a9237b3@nixpkgs.nixlore.dev>
In-Reply-To: <230301@nixpkgs.nixlore.dev>
References: <230301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230301/commits/41879a9237b3ac17f659675b94b6465e2b8d21d0
X-GitHub-Login: HaxSam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/ani-cli/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/video/ani-cli/default.nix b/pkgs/applications/video/ani-cli/default.nix
index 2a25ef28f163..754983ebb715 100644
--- a/pkgs/applications/video/ani-cli/default.nix
+++ b/pkgs/applications/video/ani-cli/default.nix
@@ -15,9 +15,13 @@
 , aria2
 , player ? "mpv"
 , chromecastSupport ? false
-, sync ? false
+, syncSupport ? false
 }:
 
+let player = lib.optional (player == "mpv") mpv
+  ++ lib.optional (player == "vlc") vlc
+  ++ lib.optional (player == "iina") iina
+in
 stdenvNoCC.mkDerivation rec {
   pname = "ani-cli";
   version = "4.2";
@@ -31,11 +35,9 @@ stdenvNoCC.mkDerivation rec {
 
   nativeBuildInputs = [ makeWrapper ];
   runtimeDependencies = [ gnugrep gnused curl fzf ffmpeg aria2 ]
-    ++ lib.optional (player == "mpv") mpv
-    ++ lib.optional (player == "vlc") vlc
-    ++ lib.optional (player == "iina") iina
+    ++ player
     ++ lib.optional chromecastSupport catt
-    ++ lib.optional sync syncplay;
+    ++ lib.optional syncSupport syncplay;
 
   installPhase = ''
     runHook preInstall
