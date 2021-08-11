From: "Tom Repetti" <trepetti@cs.columbia.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] svls: fix build by reverting to Rust 1.45
Date: Wed, 11 Aug 2021 00:20:48 +0000
Message-ID: <133443.patch.96175362e050@nixpkgs.nixlore.dev>
In-Reply-To: <133443@nixpkgs.nixlore.dev>
References: <133443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133443/commits/96175362e050a7ca039c0a8dd663906d2bc5ffed
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 440ea81ce2ff..63a8269b3eb5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14334,7 +14334,11 @@ in
     rustPlatform = rustPackages_1_45.rustPlatform;
   };
 
-  svls = callPackage ../development/tools/misc/svls { };
+  svls = callPackage ../development/tools/misc/svls {
+    # Version 0.1.28 has a dependency on lexical_core 0.7.4 that will not build with Rust 1.53.
+    # To be fixed in the next release.
+    rustPlatform = rustPackages_1_45.rustPlatform;
+  };
 
   swarm = callPackage ../development/tools/analysis/swarm { };
 
