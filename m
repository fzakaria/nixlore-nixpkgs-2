From: "HaxSam" <haxsam@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] ani-cli: remove trailing whitespace
Date: Sat, 06 May 2023 09:08:02 +0000
Message-ID: <230301.patch.91549362d77d@nixpkgs.nixlore.dev>
In-Reply-To: <230301@nixpkgs.nixlore.dev>
References: <230301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230301/commits/91549362d77d3e7ef6482d583923187391824624
X-GitHub-Login: HaxSam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/ani-cli/default.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/video/ani-cli/default.nix b/pkgs/applications/video/ani-cli/default.nix
index 87face6562a1..1bd26bdc1d93 100644
--- a/pkgs/applications/video/ani-cli/default.nix
+++ b/pkgs/applications/video/ani-cli/default.nix
@@ -31,20 +31,20 @@ stdenvNoCC.mkDerivation rec {
 
   nativeBuildInputs = [ makeWrapper ];
   runtimeDependencies = [ gnugrep gnused curl fzf ffmpeg aria2 ]
-    ++ lib.optional (player == "mpv")
-    ++ lib.optional (player == "vlc") vlc 
-    ++ lib.optional (player == "iina") iina
-    ++ lib.optional chromecastSupport catt
-    ++ lib.optional sync syncplay;
+		++ lib.optional (player == "mpv")
+		++ lib.optional (player == "vlc") vlc
+		++ lib.optional (player == "iina") iina
+		++ lib.optional chromecastSupport catt
+		++ lib.optional sync syncplay;
 
   installPhase = ''
-    runHook preInstall
+		runHook preInstall
     
     install -Dm755 ani-cli $out/bin/ani-cli
-    
+
     wrapProgram $out/bin/ani-cli \
       --prefix PATH : ${lib.makeBinPath runtimeDependencies}
-      
+
     runHook postInstall
   '';
 
