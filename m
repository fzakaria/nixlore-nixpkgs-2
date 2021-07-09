From: "Thomas Churchman" <thomas@kepow.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] rPackages.R_cache: fix build
Date: Fri, 09 Jul 2021 11:05:51 +0000
Message-ID: <129746.patch.10591a429547@nixpkgs.nixlore.dev>
In-Reply-To: <129746@nixpkgs.nixlore.dev>
References: <129746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129746/commits/10591a429547317f05b9f911e688b74ba404de2e
X-GitHub-Login: tomcur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable checks as it tries to write to home folder storage in the tests
---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 6e04e60bfb5c..8c010c74c2a8 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -644,6 +644,7 @@ let
     "Rmpi"     # tries to run MPI processes
     "pbdMPI"   # tries to run MPI processes
     "data_table" # fails to rename shared library before check
+    "R_cache"  # tries to write to home folder on check
   ];
 
   # Packages which cannot be installed due to lack of dependencies or other reasons.
