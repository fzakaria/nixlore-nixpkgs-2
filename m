From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] direnv: compatibility with environment.shellFiles
Date: Tue, 09 Jun 2020 16:17:31 +0000
Message-ID: <89943.patch.87914f28ce25@nixpkgs.nixlore.dev>
In-Reply-To: <89943@nixpkgs.nixlore.dev>
References: <89943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89943/commits/87914f28ce251887e4a725ade23f98159bf1f661
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/direnv/default.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/direnv/default.nix b/pkgs/tools/misc/direnv/default.nix
index 47668986a460..855720fef85b 100644
--- a/pkgs/tools/misc/direnv/default.nix
+++ b/pkgs/tools/misc/direnv/default.nix
@@ -1,6 +1,7 @@
 { stdenv, fetchFromGitHub, buildGoModule, bash }:
-
-buildGoModule rec {
+let
+  shells = [ "bash" "fish" "zsh" ];
+in buildGoModule rec {
   pname = "direnv";
   version = "2.21.3";
 
@@ -23,10 +24,18 @@ buildGoModule rec {
     make BASH_PATH=$BASH_PATH
   '';
 
+  outputs = [ "out" ]
+    ++ map (sh:"${sh}_interactiveShellInit") shells;
+
   installPhase = ''
     make install DESTDIR=$out
     mkdir -p $out/share/fish/vendor_conf.d
-    echo "eval ($out/bin/direnv hook fish)" > $out/share/fish/vendor_conf.d/direnv.fish
+
+    ${stdenv.lib.concatMapStrings (sh: ''
+      $out/bin/direnv hook ${sh} > $${sh}_interactiveShellInit
+    '') shells}
+
+    ln -s $fish_interactiveShellInit $out/share/fish/vendor_conf.d/direnv.fish
   '';
 
   meta = with stdenv.lib; {
