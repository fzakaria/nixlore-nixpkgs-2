From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xjobs: replace dead checkPhase by doInstallCheck
Date: Sun, 13 Dec 2026 12:22:57 +0000
Message-ID: <601826.patch.94c0b9f10978@nixpkgs.nixlore.dev>
In-Reply-To: <601826@nixpkgs.nixlore.dev>
References: <601826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601826/commits/94c0b9f109783616dfe31ad399124d083d691c6e
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I89085acb57754e742287d14c79663aac6a6a6964
---
 pkgs/by-name/xj/xjobs/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/xj/xjobs/package.nix b/pkgs/by-name/xj/xjobs/package.nix
index e48d8832478c..45917b46a242 100644
--- a/pkgs/by-name/xj/xjobs/package.nix
+++ b/pkgs/by-name/xj/xjobs/package.nix
@@ -6,6 +6,7 @@
   installShellFiles,
   ncurses,
   which,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -31,11 +32,13 @@ stdenv.mkDerivation (finalAttrs: {
     ncurses
   ];
 
-  checkPhase = ''
-    runHook preCheck
-    ./xjobs -V
-    runHook postCheck
-  '';
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  versionCheckProgramArg = "-V";
 
   installPhase = ''
     runHook preInstall
