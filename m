From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sbt-extras: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 19:56:50 +0000
Message-ID: <601507.patch.71f05b77a85c@nixpkgs.nixlore.dev>
In-Reply-To: <601507@nixpkgs.nixlore.dev>
References: <601507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601507/commits/71f05b77a85ca3791ac67ef0b2bf454202c587da
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sbt-extras/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sb/sbt-extras/package.nix b/pkgs/by-name/sb/sbt-extras/package.nix
index 296c36bbfee1..8d377bd9e369 100644
--- a/pkgs/by-name/sb/sbt-extras/package.nix
+++ b/pkgs/by-name/sb/sbt-extras/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   which,
   curl,
   makeWrapper,
@@ -30,8 +31,13 @@ stdenv.mkDerivation rec {
 
   dontBuild = true;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
+  buildInputs = [ bashNonInteractive ]; # Shebang of bin/sbt
+
   installPhase = ''
     runHook preInstall
 
