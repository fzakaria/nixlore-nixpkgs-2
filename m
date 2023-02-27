From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] netcdf-cxx4: during tests, use netcdf's installed plugins
Date: Mon, 27 Feb 2023 20:43:20 +0000
Message-ID: <218675.patch.6123056e1840@nixpkgs.nixlore.dev>
In-Reply-To: <218675@nixpkgs.nixlore.dev>
References: <218675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218675/commits/6123056e1840d9d56d7d8723ecd30eeb3df11675
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/netcdf-cxx4/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/netcdf-cxx4/default.nix b/pkgs/development/libraries/netcdf-cxx4/default.nix
index 82d0e8c132d0..3eed199a641e 100644
--- a/pkgs/development/libraries/netcdf-cxx4/default.nix
+++ b/pkgs/development/libraries/netcdf-cxx4/default.nix
@@ -21,6 +21,9 @@ stdenv.mkDerivation rec {
   # Setting Filter....Caught unexpected exception.
   doCheck = false;
   enableParallelChecking = false;
+  preCheck = ''
+    export HDF5_PLUGIN_PATH=${netcdf}/lib/hdf5-plugins
+  '';
 
   meta = {
     description = "C++ API to manipulate netcdf files";
