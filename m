From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libminc: hdf5 -> hdf5_1_10
Date: Thu, 15 Apr 2021 21:20:34 +0000
Message-ID: <119572.patch.a7e6653290a0@nixpkgs.nixlore.dev>
In-Reply-To: <119572@nixpkgs.nixlore.dev>
References: <119572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119572/commits/a7e6653290a0e19f9ddd7789909c0d6d2d3f953f
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- unbreaks build broken by merge of #117584/669636256265f6e47cc75126b7b003c4554d0acb
- needed due to libminc test segfault (https://github.com/BIC-MNI/libminc/issues/114)
---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 289682b22558..a1747b4aad00 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15860,7 +15860,9 @@ in
 
   libmilter = callPackage ../development/libraries/libmilter { };
 
-  libminc = callPackage ../development/libraries/libminc { };
+  libminc = callPackage ../development/libraries/libminc {
+    hdf5 = hdf5_1_10;
+  };
 
   libmirage = callPackage ../misc/emulators/cdemu/libmirage.nix { };
 
