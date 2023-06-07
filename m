From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/79] haskellPackages.hledger*: rely on install(1) and installManPage
Date: Wed, 07 Jun 2023 10:46:40 +0000
Message-ID: <236431.patch.3582fd1e3cc8@nixpkgs.nixlore.dev>
In-Reply-To: <236431@nixpkgs.nixlore.dev>
References: <236431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236431/commits/3582fd1e3cc8517f8b52e1f248a62a97d6db850b
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes the code a bit simpler and allows us to fall back on existing solutions.
---
 .../haskell-modules/configuration-nix.nix            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 8581b8187b66..c42a470bb1ad 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -222,15 +222,15 @@ self: super: builtins.intersectAttrs super {
       # hledger it additionally has all the other man pages in embeddedfiles/
       # which we ignore.
       installHledgerManPages = overrideCabal (drv: {
+        buildTools = drv.buildTools or [] ++ [
+          pkgs.buildPackages.installShellFiles
+        ];
         postInstall = ''
           for i in $(seq 1 9); do
-            for j in *.$i; do
-              mkdir -p $out/share/man/man$i
-              cp -v $j $out/share/man/man$i/
-            done
+            installManPage *.$i
           done
-          mkdir -p $out/share/info
-          cp -v *.info* $out/share/info/
+
+          install -v -Dm644 *.info* -t "$out/share/info/"
         '';
       });
 
