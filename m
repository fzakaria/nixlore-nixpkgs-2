From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/28] skim: add shellPkgs
Date: Mon, 25 Jan 2021 12:11:12 +0000
Message-ID: <110762.patch.59f3f532f33c@nixpkgs.nixlore.dev>
In-Reply-To: <110762@nixpkgs.nixlore.dev>
References: <110762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110762/commits/59f3f532f33c23a61c1e9ddd7d6b97c8682c668f
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/skim/default.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/skim/default.nix b/pkgs/tools/misc/skim/default.nix
index e7a39709630e..5638666c310c 100644
--- a/pkgs/tools/misc/skim/default.nix
+++ b/pkgs/tools/misc/skim/default.nix
@@ -9,7 +9,8 @@ rustPlatform.buildRustPackage rec {
     sha256 = "0yvjzmz2vqc63l8911jflqf5aww7wxsav2yal5wg9ci9hzq6dl7j";
   };
 
-  outputs = [ "out" "vim" ];
+  shells = [ "bash" "fish" "zsh" ];
+  outputs = [ "out" "vim" ] ++ (map (sh:"interactiveShellInit_${sh}") shells);
 
   cargoSha256 = "1jk2vcm2z6r1xd6md98jzpcy7kdwp5p2fzxvvaz9qscyfnx28x17";
 
@@ -30,6 +31,21 @@ rustPlatform.buildRustPackage rec {
     echo $out/share/skim
     SCRIPT
     chmod +x $out/bin/sk-share
+
+    (
+      echo 'if [[ :$SHELLOPTS: =~ :(vi|emacs): ]]; then'
+      cat $out/share/skim/{completion,key-bindings}.bash
+      echo fi
+    ) > $interactiveShellInit_bash
+    (
+      echo 'if [[ $options[zle] = on ]]; then'
+      cat $out/share/skim/{completion,key-bindings}.zsh
+      echo fi
+    ) > $interactiveShellInit_zsh
+    (
+      cat $out/share/skim/key-bindings.fish
+      echo skim_key_bindings
+    ) > $interactiveShellInit_fish
   '';
 
   # https://github.com/lotabout/skim/issues/440
