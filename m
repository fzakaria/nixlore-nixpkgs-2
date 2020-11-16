From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.grpcio: split outputs to avoid runtime build references
Date: Mon, 16 Nov 2020 03:32:12 +0000
Message-ID: <103945.patch.cc85582ddf11@nixpkgs.nixlore.dev>
In-Reply-To: <103945@nixpkgs.nixlore.dev>
References: <103945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103945/commits/cc85582ddf11e9a334c2ec18be59d76cebcbf158
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

protobuf propagates build-arch protobuf, and this commit prevents it from
ending up in grpcio's runtime closure.
---
 pkgs/development/python-modules/grpcio/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/grpcio/default.nix b/pkgs/development/python-modules/grpcio/default.nix
index 9311838627a1..55d569c90547 100644
--- a/pkgs/development/python-modules/grpcio/default.nix
+++ b/pkgs/development/python-modules/grpcio/default.nix
@@ -6,6 +6,8 @@ buildPythonPackage rec {
   inherit (grpc) src version;
   pname = "grpcio";
 
+  outputs = [ "out" "dev" ];
+
   nativeBuildInputs = [ cython pkgconfig ]
                     ++ stdenv.lib.optional stdenv.isDarwin darwin.cctools;
 
