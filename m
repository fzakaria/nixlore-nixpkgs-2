From: "penglei" <penglei@ybyte.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tig: fix segmentation on aarch64-darwin
Date: Mon, 27 Jun 2022 02:38:46 +0000
Message-ID: <179275.patch.af1f9a541336@nixpkgs.nixlore.dev>
In-Reply-To: <179275@nixpkgs.nixlore.dev>
References: <179275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179275/commits/af1f9a541336210cb2e829cc6e7d11700eac7b65
X-GitHub-Login: penglei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 233ae5c9a2bd..a6896a99ddec 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30256,7 +30256,9 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  tig = callPackage ../applications/version-management/git-and-tools/tig { };
+  tig = callPackage ../applications/version-management/git-and-tools/tig {
+    readline = readline81;
+  };
 
   tilemaker = callPackage ../applications/misc/tilemaker { };
 
