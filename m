From: "Arthur Gautier" <baloo@superbaloo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zeroconf: disable tests when cross-compiling
Date: Wed, 13 Jan 2021 00:27:43 +0000
Message-ID: <109241.patch.66fa0e240a56@nixpkgs.nixlore.dev>
In-Reply-To: <109241@nixpkgs.nixlore.dev>
References: <109241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109241/commits/66fa0e240a56c6bfd374ccef4a6406fccf4f16ac
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Arthur Gautier <baloo@superbaloo.net>
---
 pkgs/development/python-modules/zeroconf/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/zeroconf/default.nix b/pkgs/development/python-modules/zeroconf/default.nix
index a3b00ec32324..a87ff0226987 100644
--- a/pkgs/development/python-modules/zeroconf/default.nix
+++ b/pkgs/development/python-modules/zeroconf/default.nix
@@ -33,6 +33,10 @@ buildPythonPackage rec {
   ] ++ lib.optionals stdenv.isDarwin [
     "test_lots_of_names"
   ];
+
+  # disable tests requiring network when cross-compiling
+  doCheck = stdenv.buildPlatform != stdenv.hostPlatform;
+
   __darwinAllowLocalNetworking = true;
 
   pythonImportsCheck = [ "zeroconf" ];
