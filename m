From: "HaxSam" <haxsam@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] ani-cli: cleanup package
Date: Sat, 06 May 2023 09:07:57 +0000
Message-ID: <230301.patch.4207486111d2@nixpkgs.nixlore.dev>
In-Reply-To: <230301@nixpkgs.nixlore.dev>
References: <230301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230301/commits/4207486111d2b2cc20acffc7e21c1c06900ea785
X-GitHub-Login: HaxSam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/ani-cli/default.nix | 25 ++++++++++++++-------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/video/ani-cli/default.nix b/pkgs/applications/video/ani-cli/default.nix
index bcbb680e6000..92f4a258457f 100644
--- a/pkgs/applications/video/ani-cli/default.nix
+++ b/pkgs/applications/video/ani-cli/default.nix
@@ -4,10 +4,18 @@
 , lib
 , gnugrep
 , gnused
-, wget
+, curl
 , fzf
 , mpv
+, vlc
+, iina
+, catt
+, syncplay
+, ffmpeg
 , aria2
+, player ? "mpv"
+, chromecast ? "false"
+, sync ? "false"
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -22,23 +30,24 @@ stdenvNoCC.mkDerivation rec {
   };
 
   nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ gnugrep gnused curl fzf ffmpeg aria2 ]
+                ++ lib.optional (player == "mpv") mpv
+                ++ lib.optional (player == "vlc") vlc
+                ++ lib.optional (player == "iina") iina
+                ++ lib.optional (chromecast != "false") catt
+                ++ lib.optional (sync != "false") syncplay;
 
   installPhase = ''
-    runHook preInstall
-
     install -Dm755 ani-cli $out/bin/ani-cli
-
     wrapProgram $out/bin/ani-cli \
-      --prefix PATH : ${lib.makeBinPath [ gnugrep gnused wget fzf mpv aria2 ]}
-
-    runHook postInstall
+      --prefix PATH : ${lib.makeBinPath buildInputs}
   '';
 
   meta = with lib; {
     homepage = "https://github.com/pystardust/ani-cli";
     description = "A cli tool to browse and play anime";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ skykanin ];
+    maintainers = with maintainers; [ skykanin haxsam ];
     platforms = platforms.unix;
   };
 }
