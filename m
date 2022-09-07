From: "Mostly Void" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Wed, 07 Sep 2022 09:22:20 +0000
Message-ID: <190109.patch.984aa72e0fa3@nixpkgs.nixlore.dev>
In-Reply-To: <190109@nixpkgs.nixlore.dev>
References: <190109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190109/commits/984aa72e0fa3da8b107daf9169730077815bfe04
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/servers/nosql/immudb/default.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/servers/nosql/immudb/default.nix b/pkgs/servers/nosql/immudb/default.nix
index 95a8299ddaf3..a2f56f4f45c9 100644
--- a/pkgs/servers/nosql/immudb/default.nix
+++ b/pkgs/servers/nosql/immudb/default.nix
@@ -11,7 +11,6 @@ let
     url = "https://github.com/codenotary/immudb-webconsole/releases/download/v${webconsoleVersion}/immudb-webconsole.tar.gz";
     sha256 = "sha256-hFSvPwSRXyrSBYktTOwIRa1+aH+mX/scDYDokvZuW1s=";
   };
-
 in
 buildGoModule rec {
   pname = "immudb";
@@ -47,14 +46,14 @@ buildGoModule rec {
   ];
 
   postInstall = ''
-      mkdir -p share/completions
-      for executable in immudb immuclient immuadmin; do
-          for shell in bash fish zsh; do
-            $out/bin/$executable completion $shell > share/completions/$executable.$shell
-            installShellCompletion share/completions/$executable.$shell
-          done
-        done
-    '';
+    mkdir -p share/completions
+    for executable in immudb immuclient immuadmin; do
+      for shell in bash fish zsh; do
+        $out/bin/$executable completion $shell > share/completions/$executable.$shell
+        installShellCompletion share/completions/$executable.$shell
+      done
+    done
+  '';
 
   meta = with lib; {
     description = "Immutable database based on zero trust, SQL and Key-Value, tamperproof, data change history";
