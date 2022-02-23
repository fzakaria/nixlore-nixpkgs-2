From: "Jack Coughlin" <jack@johnbcoughlin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Disable stackprotector on aarch64-darwin for PETSc
Date: Wed, 23 Feb 2022 03:24:00 +0000
Message-ID: <161451.patch.1fdf67b6917e@nixpkgs.nixlore.dev>
In-Reply-To: <161451@nixpkgs.nixlore.dev>
References: <161451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161451/commits/1fdf67b6917e64f95c7c42d242ba730a57a5ddb8
X-GitHub-Login: johnbcoughlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/petsc/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/science/math/petsc/default.nix b/pkgs/development/libraries/science/math/petsc/default.nix
index 4a4208e1cbe4..3eb0fa66dfaa 100644
--- a/pkgs/development/libraries/science/math/petsc/default.nix
+++ b/pkgs/development/libraries/science/math/petsc/default.nix
@@ -67,6 +67,11 @@ stdenv.mkDerivation rec {
 
   configureScript = "python ./configure";
 
+  # disable stackprotector on aarch64-darwin for now
+  # https://github.com/NixOS/nixpkgs/issues/158730
+  # see https://github.com/NixOS/nixpkgs/issues/127608 for a similar issue
+  hardeningDisable = lib.optionals (stdenv.isAarch64 && stdenv.isDarwin) [ "stackprotector" ];
+
   enableParallelBuilding = true;
   doCheck = stdenv.hostPlatform == stdenv.buildPlatform;
 
