From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pigeons: skip home directory test on darwin
Date: Sun, 13 Dec 2026 20:57:18 +0000
Message-ID: <602024.patch.3d7a7ba684cf@nixpkgs.nixlore.dev>
In-Reply-To: <602024@nixpkgs.nixlore.dev>
References: <602024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602024/commits/3d7a7ba684cf106b2081af911d0756a7b0006e2e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pigeons/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pi/pigeons/package.nix b/pkgs/by-name/pi/pigeons/package.nix
index de2f1cab51ec..e3756fbde9ca 100644
--- a/pkgs/by-name/pi/pigeons/package.nix
+++ b/pkgs/by-name/pi/pigeons/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   rustPlatform,
   nix-update-script,
@@ -23,6 +24,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   preCheck = ''
     export HOME="$NIX_BUILD_TOP"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Looks up the home directory in the user database but compares it with $HOME
+    appendToVar checkFlags --skip=config::tests::config_path_for_user_lands_in_that_users_home
   '';
 
   doInstallCheck = true;
