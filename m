From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Apply suggestions from code review
Date: Tue, 13 Apr 2021 13:40:53 +0000
Message-ID: <119334.patch.965b9e5dbd7e@nixpkgs.nixlore.dev>
In-Reply-To: <119334@nixpkgs.nixlore.dev>
References: <119334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119334/commits/965b9e5dbd7e8b8fa2ac8dc4659eb3e40754608a
X-GitHub-Login: ewok-old
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/todofi.sh/default.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/office/todofi.sh/default.nix b/pkgs/applications/office/todofi.sh/default.nix
index e6212068e6bd..35b13372eb3d 100644
--- a/pkgs/applications/office/todofi.sh/default.nix
+++ b/pkgs/applications/office/todofi.sh/default.nix
@@ -27,18 +27,10 @@ stdenv.mkDerivation rec {
     install -Dm 755 todofi.sh -t $out/bin
   '';
 
-  wrapperPath = with lib; makeBinPath [
-    coreutils
-    gawk
-    gnugrep
-    gnused
-    rofi
-    todo-txt-cli
-  ];
-
-  fixupPhase = ''
+  postFixup = ''
     patchShebangs $out/bin
-    wrapProgram $out/bin/todofi.sh --prefix PATH : "${wrapperPath}"
+    wrapProgram $out/bin/todofi.sh --prefix PATH : "${lib.makeBinPath [ coreutils gawk gnugrep gnused rofi todo-txt-cli ];
+}"
   '';
 
   meta = with lib; {
