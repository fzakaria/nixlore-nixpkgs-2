From: "Andrei Pampu" <pampu.s.andrei@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] jackett: add test passthru
Date: Thu, 11 Mar 2021 15:09:30 +0000
Message-ID: <115945.patch.1b7245320119@nixpkgs.nixlore.dev>
In-Reply-To: <115945@nixpkgs.nixlore.dev>
References: <115945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115945/commits/1b72453201191964c514424b3d3f789057c6fa51
X-GitHub-Login: andreisergiu98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jackett/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/jackett/default.nix b/pkgs/servers/jackett/default.nix
index f09fd2dbf0a3..e9bd9ea13da1 100644
--- a/pkgs/servers/jackett/default.nix
+++ b/pkgs/servers/jackett/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, dotnetCorePackages, makeWrapper, curl, icu60, openssl, zlib }:
+{ lib, stdenv, fetchurl, dotnetCorePackages, makeWrapper, curl, icu60, openssl, zlib, nixosTests }:
 
 stdenv.mkDerivation rec {
   pname = "jackett";
@@ -21,6 +21,10 @@ stdenv.mkDerivation rec {
           curl icu60 openssl zlib ]}
   '';
 
+  passthru.tests = {
+    smoke-test = nixosTests.jackett;
+  };
+
   meta = with lib; {
     description = "API Support for your favorite torrent trackers";
     homepage = "https://github.com/Jackett/Jackett/";
