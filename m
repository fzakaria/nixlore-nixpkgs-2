From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] influxdb: add passthru.tests
Date: Wed, 19 Oct 2022 08:19:29 +0000
Message-ID: <196725.patch.c70eefac4ef3@nixpkgs.nixlore.dev>
In-Reply-To: <196725@nixpkgs.nixlore.dev>
References: <196725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196725/commits/c70eefac4ef335e08ca0fa84726674cae641efd6
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/influxdb/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/nosql/influxdb/default.nix b/pkgs/servers/nosql/influxdb/default.nix
index ea65a759dacf..185c246e6fac 100644
--- a/pkgs/servers/nosql/influxdb/default.nix
+++ b/pkgs/servers/nosql/influxdb/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub, stdenv, pkg-config, rustPlatform, llvmPackages, libiconv, fetchpatch }:
+{ lib, buildGoModule, fetchFromGitHub, stdenv, pkg-config, rustPlatform, llvmPackages, libiconv, fetchpatch, nixosTests }:
 
 let
   libflux_version = "0.170.1";
@@ -78,6 +78,8 @@ buildGoModule rec {
 
   excludedPackages = "test";
 
+  passthru.tests = { inherit (nixosTests) influxdb; };
+
   meta = with lib; {
     description = "An open-source distributed time series database";
     license = licenses.mit;
