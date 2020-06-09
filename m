From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] autojump: adapted to environment.shellFiles
Date: Tue, 09 Jun 2020 16:17:30 +0000
Message-ID: <89943.patch.4811920cc181@nixpkgs.nixlore.dev>
In-Reply-To: <89943@nixpkgs.nixlore.dev>
References: <89943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89943/commits/4811920cc181572706266d762765c339635fef13
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/autojump/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/autojump/default.nix b/pkgs/tools/misc/autojump/default.nix
index 85e500388341..121f6f6d66eb 100644
--- a/pkgs/tools/misc/autojump/default.nix
+++ b/pkgs/tools/misc/autojump/default.nix
@@ -1,6 +1,7 @@
 { stdenv, fetchFromGitHub, python, bash }:
-
-stdenv.mkDerivation rec {
+let
+  shells = [ "bash" "fish" "zsh"];
+in stdenv.mkDerivation rec {
   pname = "autojump";
   version = "22.5.3";
 
@@ -13,6 +14,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ python bash ];
   dontBuild = true;
+  outputs = [ "out" ]
+    ++ map (sh:"${sh}_interactiveShellInit") shells;
 
   installPhase = ''
     python ./install.py -d "$out" -p "" -z "$out/share/zsh/site-functions/"
@@ -21,6 +24,10 @@ stdenv.mkDerivation rec {
     install -Dt "$out/share/bash-completion/completions/" -m444 "$out/share/autojump/autojump.bash"
     install -Dt "$out/share/fish/vendor_conf.d/" -m444 "$out/share/autojump/autojump.fish"
     install -Dt "$out/share/zsh/site-functions/" -m444 "$out/share/autojump/autojump.zsh"
+
+    ${stdenv.lib.concatMapStrings (sh: ''
+      ln $out/share/autojump/autojump.${sh} $${sh}_interactiveShellInit
+    '') shells}
   '';
 
   meta = with stdenv.lib; {
