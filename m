From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] jflex: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 20:24:24 +0000
Message-ID: <601527.patch.5c589e759a44@nixpkgs.nixlore.dev>
In-Reply-To: <601527@nixpkgs.nixlore.dev>
References: <601527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601527/commits/5c589e759a44ca0713ecc01b461a54fc009ad16a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jf/jflex/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/jf/jflex/package.nix b/pkgs/by-name/jf/jflex/package.nix
index 1758dd664c67..eb1c5bdaa56e 100644
--- a/pkgs/by-name/jf/jflex/package.nix
+++ b/pkgs/by-name/jf/jflex/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   jre,
 }:
 
@@ -14,6 +15,12 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-4MHp7vkf9t8E1z+l6v8T86ArZ5/uFHTlzK4AciTfbfY=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebang of bin/jflex
+  buildInputs = [ bashNonInteractive ];
+
   sourceRoot = "${pname}-${version}";
 
   installPhase = ''
