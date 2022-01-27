From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] hydra-unstable: use unstable nix
Date: Thu, 27 Jan 2022 23:23:46 +0000
Message-ID: <157072.patch.7dd686eb8358@nixpkgs.nixlore.dev>
In-Reply-To: <157072@nixpkgs.nixlore.dev>
References: <157072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157072/commits/7dd686eb83581614226a18da8eaff39f779f8e35
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5d711a699025..35cba41b034f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17191,8 +17191,9 @@ with pkgs;
 
   hwloc = callPackage ../development/libraries/hwloc {};
 
-  inherit (callPackage ../development/tools/misc/hydra { })
-    hydra-unstable;
+  hydra-unstable = callPackage ../development/tools/misc/hydra {
+    nix = nixVersions.unstable;
+  };
 
   hydra-cli = callPackage ../development/tools/misc/hydra-cli { };
 
