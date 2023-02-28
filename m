From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] netcdf-cxx4: during tests, use netcdf's installed plugins
Date: Tue, 28 Feb 2023 00:16:31 +0000
Message-ID: <218715.patch.0760f4f3e74d@nixpkgs.nixlore.dev>
In-Reply-To: <218715@nixpkgs.nixlore.dev>
References: <218715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218715/commits/0760f4f3e74d17f3cdbd16deb443a28761d71a9d
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6123056e1840d9d56d7d8723ecd30eeb3df11675)
---
 pkgs/development/libraries/netcdf-cxx4/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/netcdf-cxx4/default.nix b/pkgs/development/libraries/netcdf-cxx4/default.nix
index 698a8152a445..5f0fade2566e 100644
--- a/pkgs/development/libraries/netcdf-cxx4/default.nix
+++ b/pkgs/development/libraries/netcdf-cxx4/default.nix
@@ -19,6 +19,9 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
   enableParallelChecking = false;
+  preCheck = ''
+    export HDF5_PLUGIN_PATH=${netcdf}/lib/hdf5-plugins
+  '';
 
   meta = {
     description = "C++ API to manipulate netcdf files";
