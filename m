From: "Roland Synnestvedt" <roland.synnestvedt@betterhelp.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] levant: 0.3.0 pin to go 1.17 The build with go 1.18 is broken on Darwin.
Date: Fri, 29 Jul 2022 19:05:31 +0000
Message-ID: <183766.patch.267dbcce5e37@nixpkgs.nixlore.dev>
In-Reply-To: <183766@nixpkgs.nixlore.dev>
References: <183766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183766/commits/267dbcce5e3754b9e030ff15198c30e903463142
X-GitHub-Login: rsynnest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a978d6810c52..66897c32c481 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27783,6 +27783,9 @@ with pkgs;
   leftwm = callPackage ../applications/window-managers/leftwm { };
 
   levant = callPackage ../applications/networking/cluster/levant { };
+    # pinned due to build failure or vendoring problems. When unpinning double check with: nix-build -A $name.go-modules --rebuild
+    buildGoModule = buildGo117Module;
+  };
 
   lwm = callPackage ../applications/window-managers/lwm { };
 
