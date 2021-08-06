From: =?utf-8?q?Rafael_Fern=C3=A1ndez_L=C3=B3pez?= <ereslibre@ereslibre.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kubebuilder: only build the `cmd` package
Date: Fri, 06 Aug 2021 14:25:04 +0000
Message-ID: <132903.patch.4c946ee3ee3a@nixpkgs.nixlore.dev>
In-Reply-To: <132903@nixpkgs.nixlore.dev>
References: <132903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132903/commits/4c946ee3ee3a1a900b8fb536aa782bcd164e1def
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/kubebuilder/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/kubebuilder/default.nix b/pkgs/applications/networking/cluster/kubebuilder/default.nix
index 3a3193cd5904..5784c2a472ef 100644
--- a/pkgs/applications/networking/cluster/kubebuilder/default.nix
+++ b/pkgs/applications/networking/cluster/kubebuilder/default.nix
@@ -18,7 +18,7 @@ buildGoModule rec {
   };
   vendorSha256 = "0zxyd950ksjswja64rfri5v2yaalfg6qmq8215ildgrcavl9974n";
 
-  subPackages = ["cmd" "pkg/..."];
+  subPackages = ["cmd"];
 
   preBuild = ''
     export buildFlagsArray+=("-ldflags=-X main.kubeBuilderVersion=v${version} \
