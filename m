From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pokemon-colorscripts-mac: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 19:47:43 +0000
Message-ID: <601501.patch.ebe66629accd@nixpkgs.nixlore.dev>
In-Reply-To: <601501@nixpkgs.nixlore.dev>
References: <601501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601501/commits/ebe66629accd84dffc9eae56bac9a405e27f4dd2
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pokemon-colorscripts-mac/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/pokemon-colorscripts-mac/package.nix b/pkgs/by-name/po/pokemon-colorscripts-mac/package.nix
index 1b4199b25d53..3c9e114e8387 100644
--- a/pkgs/by-name/po/pokemon-colorscripts-mac/package.nix
+++ b/pkgs/by-name/po/pokemon-colorscripts-mac/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   coreutils,
   fetchFromGitHub,
 }:
@@ -16,7 +17,13 @@ stdenv.mkDerivation {
     sha256 = "06b86qy2fpzdd81n2mscc2njkrxx0dyzxpgnm1xk6ldn17c853lc";
   };
 
-  buildInputs = [ coreutils ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildInputs = [
+    bashNonInteractive # Shebang of pokemon-colorscripts.sh
+    coreutils
+  ];
 
   preBuild = ''
     patchShebangs ./install.sh
