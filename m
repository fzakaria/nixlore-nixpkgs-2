From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] yarn: update meta
Date: Fri, 27 Jan 2023 12:28:44 +0000
Message-ID: <212948.patch.4369da19c9f1@nixpkgs.nixlore.dev>
In-Reply-To: <212948@nixpkgs.nixlore.dev>
References: <212948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212948/commits/4369da19c9f1904fda639b4645c46335cf04984d
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/yarn/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/yarn/default.nix b/pkgs/development/tools/yarn/default.nix
index 7bfaa88f38b1..084dc277cb75 100644
--- a/pkgs/development/tools/yarn/default.nix
+++ b/pkgs/development/tools/yarn/default.nix
@@ -30,10 +30,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   passthru.tests = testers.testVersion { package = finalAttrs.finalPackage; };
 
   meta = with lib; {
-    homepage = "https://yarnpkg.com/";
     description = "Fast, reliable, and secure dependency management for javascript";
+    homepage = "https://classic.yarnpkg.com/";
+    changelog = "https://github.com/yarnpkg/yarn/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = licenses.bsd2;
     maintainers = with maintainers; [ offline screendriver ];
-    platforms = platforms.linux ++ platforms.darwin;
+    platforms = nodejs.meta.platforms;
   };
 })
