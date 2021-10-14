From: "rowanG077" <goemansrowan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] trellis: Revert removal of CMAKE_INSTALL_DATADIR
Date: Thu, 14 Oct 2021 06:02:59 +0000
Message-ID: <141602.patch.71ec7f4ad20b@nixpkgs.nixlore.dev>
In-Reply-To: <141602@nixpkgs.nixlore.dev>
References: <141602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141602/commits/71ec7f4ad20b5c4c4a14d2a09f6040ade87c257d
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is used to refer to the database file. Without it
many tools can't be used.
---
 pkgs/development/embedded/fpga/trellis/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/embedded/fpga/trellis/default.nix b/pkgs/development/embedded/fpga/trellis/default.nix
index 4d3859a77df8..169703ea228a 100644
--- a/pkgs/development/embedded/fpga/trellis/default.nix
+++ b/pkgs/development/embedded/fpga/trellis/default.nix
@@ -31,6 +31,8 @@ in stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake python3 ];
   cmakeFlags = [
     "-DCURRENT_GIT_VERSION=${realVersion}"
+    # TODO: should this be in stdenv instead?
+    "-DCMAKE_INSTALL_DATADIR=${placeholder "out"}/share"
   ];
 
   preConfigure = ''
