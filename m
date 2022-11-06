From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mariadb: fix nixos tests
Date: Sun, 06 Nov 2022 17:52:50 +0000
Message-ID: <199875.patch.f22af0612d56@nixpkgs.nixlore.dev>
In-Reply-To: <199875@nixpkgs.nixlore.dev>
References: <199875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199875/commits/f22af0612d569f7d49912fc5d73618ea00b58e82
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after 8b30afdd78c761bfeb92a6509b4fad2ad1461f75
---
 nixos/tests/mysql/common.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/tests/mysql/common.nix b/nixos/tests/mysql/common.nix
index c0e8f7e3b5d2..7fdf0f33d3f3 100644
--- a/nixos/tests/mysql/common.nix
+++ b/nixos/tests/mysql/common.nix
@@ -1,8 +1,5 @@
 { lib, pkgs }: {
-  mariadbPackages = lib.filterAttrs (n: _: lib.hasPrefix "mariadb" n) (pkgs.callPackage ../../../pkgs/servers/sql/mariadb {
-    inherit (pkgs.darwin) cctools;
-    inherit (pkgs.darwin.apple_sdk.frameworks) CoreServices;
-  });
+  mariadbPackages = lib.filterAttrs (n: _: lib.hasPrefix "mariadb" n) (import ../../../pkgs/servers/sql/mariadb pkgs);
   mysqlPackages = {
     inherit (pkgs) mysql80;
   };
