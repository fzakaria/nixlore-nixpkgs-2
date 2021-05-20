From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubernetes: fix generated kubeconfig
Date: Thu, 20 May 2021 20:54:17 +0000
Message-ID: <123831.patch.d4fc6ab300a9@nixpkgs.nixlore.dev>
In-Reply-To: <123831@nixpkgs.nixlore.dev>
References: <123831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123831/commits/d4fc6ab300a93a684fc397c4472479defd61529f
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The absence of current-context in the right place resulted in obscure
bugs. The reason this has not been detected before can only be that
it was unused.
---
 nixos/modules/services/cluster/kubernetes/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/cluster/kubernetes/default.nix b/nixos/modules/services/cluster/kubernetes/default.nix
index 0dc3649237b7..33d217ba60ed 100644
--- a/nixos/modules/services/cluster/kubernetes/default.nix
+++ b/nixos/modules/services/cluster/kubernetes/default.nix
@@ -48,8 +48,9 @@ let
         cluster = "local";
         user = name;
       };
-      current-context = "local";
+      name = "local";
     }];
+    current-context = "local";
   });
 
   caCert = secret "ca";
