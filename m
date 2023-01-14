From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unblock tarball job
Date: Sat, 14 Jan 2023 15:52:10 +0000
Message-ID: <210719.patch.6694168ccd15@nixpkgs.nixlore.dev>
In-Reply-To: <210719@nixpkgs.nixlore.dev>
References: <210719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210719/commits/6694168ccd1562aa7154589367218594125712b4
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-release-checks> Nixpkgs is not allowed to use <nixpkgs> to refer to itself.
nixpkgs-release-checks> The offending files: /nix/store/mpwvmd4mr2nx1ymw1b2r44lm34ff2vs7-source/pkgs/build-support/deterministic-uname/default.nix
---
 pkgs/build-support/deterministic-uname/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/deterministic-uname/default.nix b/pkgs/build-support/deterministic-uname/default.nix
index 917569618b4f..164136c937b9 100644
--- a/pkgs/build-support/deterministic-uname/default.nix
+++ b/pkgs/build-support/deterministic-uname/default.nix
@@ -38,7 +38,7 @@ substituteAll {
   modDirVersion = if modDirVersion != "" then modDirVersion else "unknown";
 
   meta = with lib; {
-    description = "Print certain system information (hardcoded with <nixpkgs/lib/system> values)";
+    description = "Print certain system information (hardcoded with lib/system values)";
     longDescription = ''
       This package provides a replacement for `uname` whose output depends only
       on `stdenv.buildPlatform`.  It is meant to be used from within derivations.
