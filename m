From: =?utf-8?q?Sebasti=C3=A1n_Mancilla?= <smancill@smancill.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stgit: mark as unbroken on darwin
Date: Wed, 06 Jul 2022 20:37:42 +0000
Message-ID: <180393.patch.bc068a39753d@nixpkgs.nixlore.dev>
In-Reply-To: <180393@nixpkgs.nixlore.dev>
References: <180393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180393/commits/bc068a39753d9fd74fa7521c311e47ad6757fe0d
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marked as broken by 37c633f7ae5 (treewide: pkgs/applications: mark
broken for darwin, 2022-05-28) probably by mistake. It builds and works
just fine.
---
 .../version-management/git-and-tools/stgit/default.nix           | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/version-management/git-and-tools/stgit/default.nix b/pkgs/applications/version-management/git-and-tools/stgit/default.nix
index 932ceba64a9a..1ed773bd65b4 100644
--- a/pkgs/applications/version-management/git-and-tools/stgit/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/stgit/default.nix
@@ -66,7 +66,6 @@ python3Packages.buildPythonApplication rec {
   '';
 
   meta = with lib; {
-    broken = stdenv.isDarwin;
     description = "A patch manager implemented on top of Git";
     homepage = "https://stacked-git.github.io/";
     license = licenses.gpl2Only;
