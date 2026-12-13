From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] openresolv: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 20:14:13 +0000
Message-ID: <601993.patch.217e3b12dc9d@nixpkgs.nixlore.dev>
In-Reply-To: <601993@nixpkgs.nixlore.dev>
References: <601993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601993/commits/217e3b12dc9d2f3a3b8f87ca330170c4c85b7c59
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openresolv/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/op/openresolv/package.nix b/pkgs/by-name/op/openresolv/package.nix
index 35922bde47ca..fb4a23d185ca 100644
--- a/pkgs/by-name/op/openresolv/package.nix
+++ b/pkgs/by-name/op/openresolv/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   makeWrapper,
   coreutils,
 }:
@@ -17,7 +18,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-I86BHiSI3G4xlYRJC99elHw8RyUd3eHdkV5kiEGRXNE=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
+  # Shebang of resolvconf
+  buildInputs = [ bashNonInteractive ];
 
   configurePhase = ''
     cat > config.mk <<EOF
