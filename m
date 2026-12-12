From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] semver-tool: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 20:09:01 +0000
Message-ID: <601516.patch.ba29cecf2390@nixpkgs.nixlore.dev>
In-Reply-To: <601516@nixpkgs.nixlore.dev>
References: <601516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601516/commits/ba29cecf2390d3d66e65ef5f173f2f6d87e50455
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/semver-tool/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/se/semver-tool/package.nix b/pkgs/by-name/se/semver-tool/package.nix
index 6b8fef22e845..9dafc1a6af45 100644
--- a/pkgs/by-name/se/semver-tool/package.nix
+++ b/pkgs/by-name/se/semver-tool/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -15,6 +16,12 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-BnHuiCxE0VjzMWFTEMunQ9mkebQKIKbbMxZVfBUO57Y=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebang of bin/semver
+  buildInputs = [ bashNonInteractive ];
+
   dontBuild = true; # otherwise we try to 'make' which fails.
 
   installPhase = ''
