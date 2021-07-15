From: "Mike Purvis" <mpurvis@clearpath.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ceres-solver: 2.0.0 refactor
Date: Thu, 15 Jul 2021 12:32:31 +0000
Message-ID: <130268.patch.235aeb732966@nixpkgs.nixlore.dev>
In-Reply-To: <130268@nixpkgs.nixlore.dev>
References: <130268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130268/commits/235aeb73296626d113b8ec380082a2d1eb67fb19
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move glog to being a propagated input.
---
 pkgs/development/libraries/ceres-solver/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/ceres-solver/default.nix b/pkgs/development/libraries/ceres-solver/default.nix
index 14d0e38f3d9f..3ca2c91e78dd 100644
--- a/pkgs/development/libraries/ceres-solver/default.nix
+++ b/pkgs/development/libraries/ceres-solver/default.nix
@@ -20,8 +20,9 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ cmake ];
-  buildInputs = [ eigen glog ]
+  buildInputs = [ eigen ]
     ++ lib.optional runTests gflags;
+  propagatedBuildInputs = [ glog ];
 
   # The Basel BUILD file conflicts with the cmake build directory on
   # case-insensitive filesystems, eg. darwin.
