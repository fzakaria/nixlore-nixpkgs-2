From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] EXPERIMENTAL: replace bash with oil
Date: Sat, 28 Nov 2020 14:46:59 +0000
Message-ID: <105233.patch.996682ef8690@nixpkgs.nixlore.dev>
In-Reply-To: <105233@nixpkgs.nixlore.dev>
References: <105233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105233/commits/996682ef869024f3135c636b2b75ebd584f3466e
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://www.oilshell.org/ is supposed to be compatible with Bash. Let's
find out if it's true!
---
 pkgs/top-level/all-packages.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d2aba74388a8..2a3bb0113f02 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8575,7 +8575,13 @@ in
 
   any-nix-shell = callPackage ../shells/any-nix-shell { };
 
-  bash = lowPrio (callPackage ../shells/bash/4.4.nix { });
+  burning-oil = pkgs.runCommand "bash-oil" {} ''
+    mkdir -p $out/bin
+    ln -s ${oil}/bin/osh $out/bin/sh
+    ln -s ${oil}/bin/osh $out/bin/bash
+  '';
+
+  bash = lowPrio (burning-oil);
   bash_5 = lowPrio (callPackage ../shells/bash/5.0.nix { });
   bashInteractive_5 = lowPrio (callPackage ../shells/bash/5.0.nix {
     interactive = true;
@@ -8583,10 +8589,7 @@ in
   });
 
   # WARNING: this attribute is used by nix-shell so it shouldn't be removed/renamed
-  bashInteractive = callPackage ../shells/bash/4.4.nix {
-    interactive = true;
-    withDocs = true;
-  };
+  bashInteractive = burning-oil;
 
   bash-completion = callPackage ../shells/bash/bash-completion { };
 
