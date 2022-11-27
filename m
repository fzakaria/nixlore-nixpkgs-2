From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/20] eclib: remove unnecessary ? null from inputs
Date: Sun, 27 Nov 2022 21:23:57 +0000
Message-ID: <203342.patch.26d618a64f2b@nixpkgs.nixlore.dev>
In-Reply-To: <203342@nixpkgs.nixlore.dev>
References: <203342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203342/commits/26d618a64f2b40d6deeeb360b7dcc85fa0491f45
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/eclib/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/eclib/default.nix b/pkgs/development/libraries/eclib/default.nix
index 30b4c5976f25..d7eb1fc07969 100644
--- a/pkgs/development/libraries/eclib/default.nix
+++ b/pkgs/development/libraries/eclib/default.nix
@@ -7,11 +7,9 @@
 # "FLINT is optional and only used for one part of sparse matrix reduction,
 # which is used in the modular symbol code but not mwrank or other elliptic
 # curve programs." -- https://github.com/JohnCremona/eclib/blob/master/README
-, withFlint ? false, flint ? null
+, withFlint ? false, flint
 }:
 
-assert withFlint -> flint != null;
-
 stdenv.mkDerivation rec {
   pname = "eclib";
   version = "20221012"; # upgrade might break the sage interface
