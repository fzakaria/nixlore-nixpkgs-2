From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] argocd: 2.7.2 -> 2.7.14
Date: Sat, 09 Sep 2023 10:05:30 +0000
Message-ID: <254216.patch.90757b411693@nixpkgs.nixlore.dev>
In-Reply-To: <254216@nixpkgs.nixlore.dev>
References: <254216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254216/commits/90757b411693e9d9fd3e8da25d2e954149904b24
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2023-40025, CVE-2023-40029 and CVE-2023-40584.

https://github.com/argoproj/argo-cd/releases/tag/v2.7.14
https://github.com/argoproj/argo-cd/releases/tag/v2.7.13
https://github.com/argoproj/argo-cd/releases/tag/v2.7.12
https://github.com/argoproj/argo-cd/releases/tag/v2.7.11
https://github.com/argoproj/argo-cd/releases/tag/v2.7.10
https://github.com/argoproj/argo-cd/releases/tag/v2.7.9
https://github.com/argoproj/argo-cd/releases/tag/v2.7.8
https://github.com/argoproj/argo-cd/releases/tag/v2.7.7
https://github.com/argoproj/argo-cd/releases/tag/v2.7.6
https://github.com/argoproj/argo-cd/releases/tag/v2.7.5
https://github.com/argoproj/argo-cd/releases/tag/v2.7.4
https://github.com/argoproj/argo-cd/releases/tag/v2.7.3
---
 pkgs/applications/networking/cluster/argocd/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/argocd/default.nix b/pkgs/applications/networking/cluster/argocd/default.nix
index a23346b2c4bb..5a64cd2bfb2f 100644
--- a/pkgs/applications/networking/cluster/argocd/default.nix
+++ b/pkgs/applications/networking/cluster/argocd/default.nix
@@ -2,17 +2,17 @@
 
 buildGoModule rec {
   pname = "argocd";
-  version = "2.7.2";
+  version = "2.7.14";
 
   src = fetchFromGitHub {
     owner = "argoproj";
     repo = "argo-cd";
     rev = "v${version}";
-    sha256 = "sha256-pmF0EJfidYRZRelvXLfwANbv+DnfgLXVeKfjRSbnKjY=";
+    hash = "sha256-Kaa6QP7TgNqgvMPhgFJNMy1FjSnflvTF9Ru3K9+KJXM=";
   };
 
   proxyVendor = true; # darwin/linux hash mismatch
-  vendorHash = "sha256-VRbNzJANWA7MjomzxNRK19Q4L+fsztMpumUbdYszYqw=";
+  vendorHash = "sha256-h4TKomZSG6fEUVxIDhsxNHaIO+1Xl40+pFWgJJ2VH4E=";
 
   # Set target as ./cmd per cli-local
   # https://github.com/argoproj/argo-cd/blob/master/Makefile#L227
