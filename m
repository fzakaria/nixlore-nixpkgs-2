From: "Daniil Iaitskov" <daniil.iaitskov@soostone.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mssql-odbc inject libcurl into unixODBC required when MsSql driver is used
Date: Fri, 21 Oct 2022 23:55:25 +0000
Message-ID: <197140.patch.06c429598874@nixpkgs.nixlore.dev>
In-Reply-To: <197140@nixpkgs.nixlore.dev>
References: <197140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197140/commits/06c4295988747c8704c4ca31f3077af09681045b
X-GitHub-Login: yaitskov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/unixODBC/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/unixODBC/default.nix b/pkgs/development/libraries/unixODBC/default.nix
index 2c424157bb41..095a516cedf6 100644
--- a/pkgs/development/libraries/unixODBC/default.nix
+++ b/pkgs/development/libraries/unixODBC/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl }:
+{ lib, stdenv, fetchurl, curlFull }:
 
 stdenv.mkDerivation rec {
   pname = "unixODBC";
@@ -12,6 +12,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-2eVcjnEYNH48ZshzOIVtrRUWtJD7fHVsFWKiwmfHO1w=";
   };
 
+  postFixup = "cp ${curlFull.out}/lib/libcurl.so $out/lib";
+
   configureFlags = [ "--disable-gui" "--sysconfdir=/etc" ];
 
   meta = with lib; {
