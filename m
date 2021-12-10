From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/81] sysdig: pin to openssl_1_1
Date: Fri, 10 Dec 2021 17:06:59 +0000
Message-ID: <150093.patch.240ace010db8@nixpkgs.nixlore.dev>
In-Reply-To: <150093@nixpkgs.nixlore.dev>
References: <150093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150093/commits/240ace010db8979fed8c0246fe978497b4404484
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix  | 1 +
 pkgs/top-level/linux-kernels.nix | 4 +++-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eb0948fca9d0..1cdfb7bbddc8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24623,6 +24623,7 @@ with pkgs;
   statifier = callPackage ../os-specific/linux/statifier { };
 
   sysdig = callPackage ../os-specific/linux/sysdig {
+    openssl = openssl_1_1;
     kernel = null;
   }; # sysdig is a client, for a driver look at linuxPackagesFor
 
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index bb19710ffd87..3dd6e2c43c30 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -442,7 +442,9 @@ in {
 
     rr-zen_workaround = callPackage ../development/tools/analysis/rr/zen_workaround.nix { };
 
-    sysdig = callPackage ../os-specific/linux/sysdig {};
+    sysdig = callPackage ../os-specific/linux/sysdig {
+      openssl = pkgs.openssl_1_1;
+    };
 
     systemtap = callPackage ../development/tools/profiling/systemtap { };
 
