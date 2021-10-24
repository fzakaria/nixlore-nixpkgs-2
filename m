From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/compilers/unison/default.nix
Date: Sun, 24 Oct 2021 14:29:08 +0000
Message-ID: <142751.patch.618b1cd54e8a@nixpkgs.nixlore.dev>
In-Reply-To: <142751@nixpkgs.nixlore.dev>
References: <142751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142751/commits/618b1cd54e8add7744b1980bc56056139467d999
X-GitHub-Login: reimeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/unison/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/unison/default.nix b/pkgs/development/compilers/unison/default.nix
index 7164bb7e9327..6c8d0854e03f 100644
--- a/pkgs/development/compilers/unison/default.nix
+++ b/pkgs/development/compilers/unison/default.nix
@@ -32,7 +32,9 @@ stdenv.mkDerivation rec {
     mkdir -p $out/bin
     mv ucm $out/bin
     mv ui $out/ui
-    wrapProgram $out/bin/ucm --prefix PATH ":" "${lib.makeBinPath [ less ]}" --set UCM_WEB_UI "$out/ui";
+    wrapProgram $out/bin/ucm \
+    	 --prefix PATH ":" "${lib.makeBinPath [ less ]}" \
+    	 --set UCM_WEB_UI "$out/ui"
   '';
 
   meta = with lib; {
