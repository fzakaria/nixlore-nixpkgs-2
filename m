From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/28] direnv: fixed shellPkgs integration
Date: Mon, 25 Jan 2021 12:11:06 +0000
Message-ID: <110762.patch.eb60f5c65dff@nixpkgs.nixlore.dev>
In-Reply-To: <110762@nixpkgs.nixlore.dev>
References: <110762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110762/commits/eb60f5c65dffd9e5b670c387e1770cfd7600a799
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/direnv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/direnv/default.nix b/pkgs/tools/misc/direnv/default.nix
index bb274e2e08cf..ab21d8d611d8 100644
--- a/pkgs/tools/misc/direnv/default.nix
+++ b/pkgs/tools/misc/direnv/default.nix
@@ -22,7 +22,7 @@ buildGoModule rec {
     make BASH_PATH=$BASH_PATH
   '';
 
-  outputs = [ "out" ] ++ map (sh: "${sh}_interactiveShellInit");
+  outputs = [ "out" ] ++ map (sh: "interactiveShellInit_${sh}");
   shells = [ "bash" "fish" "zsh" ];
 
   installPhase = ''
@@ -30,7 +30,7 @@ buildGoModule rec {
         ${lib.concatMapStrings
     (
         sh: ''
-          $out/bin/direnv hook ${sh} > ''$${sh}_interactiveShellInit
+          $out/bin/direnv hook ${sh} > ''$interactiveShellInit_${sh}
         ''
       )
     shells}
