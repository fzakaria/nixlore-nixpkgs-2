From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] kubernetes-helmPlugins.helm-git: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:33:26 +0000
Message-ID: <601560.patch.8eb631aa879e@nixpkgs.nixlore.dev>
In-Reply-To: <601560@nixpkgs.nixlore.dev>
References: <601560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601560/commits/8eb631aa879e14a5c0943eda2165789637cf3128
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212223326.d3fqtKaRUoKz64MKi-MncIgTTPIVMn75Gj7dAf1evE4@z>

---
 .../networking/cluster/helm/plugins/helm-git.nix          | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-git.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-git.nix
index ad019170b4d2..a82ea77bbe01 100644
--- a/pkgs/applications/networking/cluster/helm/plugins/helm-git.nix
+++ b/pkgs/applications/networking/cluster/helm/plugins/helm-git.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   fetchFromGitHub,
   coreutils,
   findutils,
@@ -21,8 +22,15 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-JSy6bI6XHW4JkXwffbfSFJj46BUqJvRG83sfOi8AcHM=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
+  buildInputs = [
+    bashNonInteractive # Shebangs of helm-git and helm-git-plugin.sh
+  ];
+
   # NOTE: helm-git is comprised of shell scripts.
   dontBuild = true;
 
