From: "Tom Repetti" <trepetti@cs.columbia.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] svlint: fix build by reverting to Rust 1.45
Date: Wed, 11 Aug 2021 00:20:46 +0000
Message-ID: <133443.patch.862424374c19@nixpkgs.nixlore.dev>
In-Reply-To: <133443@nixpkgs.nixlore.dev>
References: <133443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133443/commits/862424374c199e109d47a2a6ba99977bd684491d
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5e9edbebedf8..440ea81ce2ff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14328,7 +14328,11 @@ in
 
   summon = callPackage ../development/tools/summon { };
 
-  svlint = callPackage ../development/tools/analysis/svlint { };
+  svlint = callPackage ../development/tools/analysis/svlint {
+    # Version 0.4.18 has a dependency on lexical_core 0.7.4 that will not build with Rust 1.53.
+    # To be fixed in the next release.
+    rustPlatform = rustPackages_1_45.rustPlatform;
+  };
 
   svls = callPackage ../development/tools/misc/svls { };
 
