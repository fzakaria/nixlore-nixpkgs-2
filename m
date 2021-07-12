From: "D Anzorge" <d.anzorge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-cola: avoid double wrapping
Date: Mon, 12 Jul 2021 21:50:23 +0000
Message-ID: <130052.patch.e3e3baf498c8@nixpkgs.nixlore.dev>
In-Reply-To: <130052@nixpkgs.nixlore.dev>
References: <130052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130052/commits/e3e3baf498c8ad25fc20eb8b636821afd2ff5f16
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/git-cola/default.nix   | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/git-cola/default.nix b/pkgs/applications/version-management/git-and-tools/git-cola/default.nix
index ba51824fe842..f0ff57b2cb0a 100644
--- a/pkgs/applications/version-management/git-and-tools/git-cola/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-cola/default.nix
@@ -20,10 +20,8 @@ in buildPythonApplication rec {
 
   doCheck = false;
 
-  postFixup = ''
-    wrapQtApp $out/bin/git-cola
-    wrapQtApp $out/bin/git-dag
-
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
   '';
 
   meta = with lib; {
