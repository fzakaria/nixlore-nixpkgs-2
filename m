From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python310Packages.pylibmc: update disabled
Date: Sat, 06 Aug 2022 04:44:52 +0000
Message-ID: <185359.patch.3c3999e2ff8c@nixpkgs.nixlore.dev>
In-Reply-To: <185359@nixpkgs.nixlore.dev>
References: <185359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185359/commits/3c3999e2ff8c7661dbd6350cce08cd4fafc164a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylibmc/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pylibmc/default.nix b/pkgs/development/python-modules/pylibmc/default.nix
index 25bf09c12540..a7018b38c7bc 100644
--- a/pkgs/development/python-modules/pylibmc/default.nix
+++ b/pkgs/development/python-modules/pylibmc/default.nix
@@ -3,6 +3,7 @@
 , cyrus_sasl
 , fetchPypi
 , libmemcached
+, pythonOlder
 , zlib
 }:
 
@@ -11,7 +12,7 @@ buildPythonPackage rec {
   version = "1.6.2";
   format = "setuptools";
 
-  disabled = pythonAtLeast "3.7";
+  disabled = pythonOlder "3.7"; 
 
   src = fetchPypi {
     inherit pname version;
