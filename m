From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] bfscripts: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 23:03:47 +0000
Message-ID: <601580.patch.2fca67640129@nixpkgs.nixlore.dev>
In-Reply-To: <601580@nixpkgs.nixlore.dev>
References: <601580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601580/commits/2fca676401294eabb79ddb4c93329a933d7e68be
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bf/bfscripts/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/bf/bfscripts/package.nix b/pkgs/by-name/bf/bfscripts/package.nix
index 53330407929b..5e877905a213 100644
--- a/pkgs/by-name/bf/bfscripts/package.nix
+++ b/pkgs/by-name/bf/bfscripts/package.nix
@@ -1,4 +1,5 @@
 {
+  bashNonInteractive,
   fetchFromGitHub,
   git,
   lib,
@@ -47,7 +48,11 @@ stdenv.mkDerivation {
     hash = "sha256-x+hpH6D5HTl39zD0vYj6wRFw881M4AcfM+ePcgXMst8=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
+    bashNonInteractive # Shebangs of bfrshlog and bfup
     python3
   ];
 
