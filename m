From: =?utf-8?q?Bastian_K=C3=B6cher?= <info@kchr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.trustme: Fix tests on aarch64
Date: Tue, 29 Nov 2022 10:28:50 +0000
Message-ID: <203584.patch.42740da241e6@nixpkgs.nixlore.dev>
In-Reply-To: <203584@nixpkgs.nixlore.dev>
References: <203584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203584/commits/42740da241e6cdf251cadf3fa44ad6b284f13600
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trustme/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/trustme/default.nix b/pkgs/development/python-modules/trustme/default.nix
index d49f52fde3a6..fb145ac9a99a 100644
--- a/pkgs/development/python-modules/trustme/default.nix
+++ b/pkgs/development/python-modules/trustme/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage rec {
   checkInputs = [
     service-identity
     pytestCheckHook
-  ] ++ lib.optionals (!stdenv.isDarwin && !stdenv.isAarch64) [
+  ] ++ lib.optionals (!stdenv.isDarwin || !stdenv.isAarch64) [
     pyopenssl
   ];
 
