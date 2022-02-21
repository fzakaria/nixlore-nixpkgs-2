From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <stan.pitucha@envato.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rbspy: 0.10.0 -> 0.11.1
Date: Mon, 21 Feb 2022 10:06:40 +0000
Message-ID: <161209.patch.b7334992e5ee@nixpkgs.nixlore.dev>
In-Reply-To: <161209@nixpkgs.nixlore.dev>
References: <161209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161209/commits/b7334992e5ee5a73838013093a9a04766f1a1379
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the check run during building.
---
 pkgs/development/tools/rbspy/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/rbspy/default.nix b/pkgs/development/tools/rbspy/default.nix
index f9c1c5563741..32c10a1bf5d1 100644
--- a/pkgs/development/tools/rbspy/default.nix
+++ b/pkgs/development/tools/rbspy/default.nix
@@ -1,17 +1,17 @@
 {rustPlatform, fetchFromGitHub, lib}:
 rustPlatform.buildRustPackage rec {
   pname = "rbspy";
-  version = "0.10.0";
+  version = "0.11.1";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
-    rev = "v0.10.0";
-    sha256 = "sha256-zvH2oPm2tOdk4C5EDNhNgO9nt4usnuBTp+fh6xfwraQ=";
+    rev = "v${version}";
+    sha256 = "sha256-9BeQHwwnirK5Wquj6Tal8yCU/NXZGaPjXZe3cy5m98s=";
   };
 
-  cargoSha256 = "sha256-Es4COQiNZmbGdWeSyOvx4tiV1ygic3VPQLTiispVWpM=";
-  doCheck = false;
+  cargoSha256 = "sha256-DHdfv6210wAkL9vXxLr76ejFWU/eV/q3lmgsYa5Rn54=";
+  doCheck = true;
 
   meta = with lib; {
     homepage = "https://rbspy.github.io/";
