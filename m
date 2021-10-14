From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] python3Packages.requests: always provide chardet
Date: Thu, 14 Oct 2021 23:40:03 +0000
Message-ID: <141684.patch.f86eeb56582c@nixpkgs.nixlore.dev>
In-Reply-To: <141684@nixpkgs.nixlore.dev>
References: <141684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141684/commits/f86eeb56582c4349ac82c3ad42e81317e96be18c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migrating to charset-normalizer caused a few encoding issues visible in
for example python3Packages.praw.
---
 pkgs/development/python-modules/requests/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/requests/default.nix b/pkgs/development/python-modules/requests/default.nix
index 44c5b7331d61..8ba7aef46074 100644
--- a/pkgs/development/python-modules/requests/default.nix
+++ b/pkgs/development/python-modules/requests/default.nix
@@ -39,12 +39,12 @@ buildPythonPackage rec {
     certifi
     idna
     urllib3
+    chardet
   ] ++ lib.optionals (isPy3k) [
     brotlicffi
     charset-normalizer
   ] ++ lib.optionals (isPy27) [
     brotli
-    chardet
   ];
 
   checkInputs = [
