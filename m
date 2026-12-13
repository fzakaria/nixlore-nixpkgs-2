From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lsix: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 21:45:43 +0000
Message-ID: <602060.patch.94313d230e39@nixpkgs.nixlore.dev>
In-Reply-To: <602060@nixpkgs.nixlore.dev>
References: <602060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602060/commits/94313d230e39130cbd6ec225a3fb6d86189eb337
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lsix/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ls/lsix/package.nix b/pkgs/by-name/ls/lsix/package.nix
index 8b10bbcb4e69..49811b333349 100644
--- a/pkgs/by-name/ls/lsix/package.nix
+++ b/pkgs/by-name/ls/lsix/package.nix
@@ -3,6 +3,7 @@
   stdenvNoCC,
   fetchFromGitHub,
   makeWrapper,
+  bashNonInteractive,
   imagemagick,
 }:
 
@@ -17,8 +18,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     sha256 = "sha256-msTG7otjzksg/2XyPDy31LEb7uGXSgB8fzfHvad9nPA=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
+  # Shebang of lsix
+  buildInputs = [ bashNonInteractive ];
+
   installPhase = ''
     runHook preInstall
 
