From: "Will Jones" <will@sacharissa.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-lfs: Build subcommands
Date: Fri, 14 Jan 2022 14:04:28 +0000
Message-ID: <155011.patch.7ec65f335437@nixpkgs.nixlore.dev>
In-Reply-To: <155011@nixpkgs.nixlore.dev>
References: <155011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155011/commits/7ec65f335437c5ad70c885cea0d907688e472f2f
X-GitHub-Login: lunaris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current version of `git-lfs` doesn't work very well due to a missing
code-generation step in its build process. This commit fixes its
derivation so that this step is run.
---
 pkgs/applications/version-management/git-lfs/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/version-management/git-lfs/default.nix b/pkgs/applications/version-management/git-lfs/default.nix
index c5422d9a6c6c..78a393eb5e44 100644
--- a/pkgs/applications/version-management/git-lfs/default.nix
+++ b/pkgs/applications/version-management/git-lfs/default.nix
@@ -19,6 +19,12 @@ buildGoPackage rec {
 
   subPackages = [ "." ];
 
+  preBuild = ''
+    pushd go/src/github.com/git-lfs/git-lfs
+      go generate ./commands
+    popd
+  '';
+
   postBuild = ''
     make -C go/src/${goPackagePath} man
   '';
