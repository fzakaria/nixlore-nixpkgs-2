From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Revert "netcdfcxx4: disable tests"
Date: Mon, 27 Feb 2023 20:43:21 +0000
Message-ID: <218675.patch.de8e79c9ba13@nixpkgs.nixlore.dev>
In-Reply-To: <218675@nixpkgs.nixlore.dev>
References: <218675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218675/commits/de8e79c9ba13bc023278cf0d35990738108b9b8a
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 18df4e28c44ac5dfc36002395ccdb365e0df9bae.
---
 pkgs/development/libraries/netcdf-cxx4/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/netcdf-cxx4/default.nix b/pkgs/development/libraries/netcdf-cxx4/default.nix
index 3eed199a641e..5f0fade2566e 100644
--- a/pkgs/development/libraries/netcdf-cxx4/default.nix
+++ b/pkgs/development/libraries/netcdf-cxx4/default.nix
@@ -17,9 +17,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake ninja ];
   buildInputs = [ netcdf hdf5 curl ];
 
-  # 10 - cxx4_test_filter (Failed)
-  # Setting Filter....Caught unexpected exception.
-  doCheck = false;
+  doCheck = true;
   enableParallelChecking = false;
   preCheck = ''
     export HDF5_PLUGIN_PATH=${netcdf}/lib/hdf5-plugins
