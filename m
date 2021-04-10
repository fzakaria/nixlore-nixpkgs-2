From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] hyperpotamus: init at 0.38.2
Date: Sat, 10 Apr 2021 09:10:05 +0000
Message-ID: <118992.patch.5ef766c8e777@nixpkgs.nixlore.dev>
In-Reply-To: <118992@nixpkgs.nixlore.dev>
References: <118992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118992/commits/5ef766c8e77723b54595b5ad772a139ed7c2176a
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/hyperpotamus/default.nix      | 1 +
 pkgs/tools/networking/hyperpotamus/hyperpotamus.nix | 4 ++--
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/hyperpotamus/default.nix b/pkgs/tools/networking/hyperpotamus/default.nix
index 7b6e54a4ff97..84b646424660 100644
--- a/pkgs/tools/networking/hyperpotamus/default.nix
+++ b/pkgs/tools/networking/hyperpotamus/default.nix
@@ -10,6 +10,7 @@ in
     description = "YAML/JSON automation scripting";
     homepage = "https://github.com/pmarkert/hyperpotamus";
     license = lib.licenses.mit;
+    maintainers = with maintainers; [ onny ];
   };
 }
 
diff --git a/pkgs/tools/networking/hyperpotamus/hyperpotamus.nix b/pkgs/tools/networking/hyperpotamus/hyperpotamus.nix
index 36da6132423c..62623127ce7e 100644
--- a/pkgs/tools/networking/hyperpotamus/hyperpotamus.nix
+++ b/pkgs/tools/networking/hyperpotamus/hyperpotamus.nix
@@ -6,7 +6,7 @@
 
 let
   nodeEnv = import ../../../development/node-packages/node-env.nix {
-    inherit (pkgs) stdenv python2 utillinux runCommand writeTextFile;
+    inherit (pkgs) lib pkgs stdenv python2 runCommand writeTextFile;
     inherit nodejs;
     libtool = if pkgs.stdenv.isDarwin then pkgs.darwin.cctools else null;
   };
@@ -14,4 +14,4 @@ in
 import ./node-packages.nix {
   inherit (pkgs) fetchurl fetchgit;
   inherit nodeEnv;
-}
\ No newline at end of file
+}
