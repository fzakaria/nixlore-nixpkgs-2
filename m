From: "Diego Rodriguez" <diego@noteable.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] address comments
Date: Tue, 29 Jun 2021 17:23:34 +0000
Message-ID: <128642.patch.6b97a729fe27@nixpkgs.nixlore.dev>
In-Reply-To: <128642@nixpkgs.nixlore.dev>
References: <128642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128642/commits/6b97a729fe27b6397f2f3d15f9cfb0d26ccbca3e
X-GitHub-Login: Chili-Man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/helm/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
index 34d4ea6e4fb1..69961a2c0a07 100644
--- a/pkgs/applications/networking/cluster/helm/default.nix
+++ b/pkgs/applications/networking/cluster/helm/default.nix
@@ -16,7 +16,11 @@ buildGoModule rec {
   doCheck = false;
 
   subPackages = [ "cmd/helm" ];
-  buildFlagsArray = [ "-ldflags=-w -s -X helm.sh/helm/v3/internal/version.version=v${version} -X helm.sh/helm/v3/internal/version.gitCommit=${gitCommit}" ];
+  ldflags = [
+    "-w" "-s"
+    "-X helm.sh/helm/v3/internal/version.version=v${version}"
+    "-X helm.sh/helm/v3/internal/version.gitCommit=${gitCommit}"
+  ];
 
   nativeBuildInputs = [ installShellFiles ];
   postInstall = ''
