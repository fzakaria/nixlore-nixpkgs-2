From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.pyhaversion: py3k only
Date: Wed, 09 Sep 2020 16:15:09 +0000
Message-ID: <97560.patch.b30dfc4f4bab@nixpkgs.nixlore.dev>
In-Reply-To: <97560@nixpkgs.nixlore.dev>
References: <97560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97560/commits/b30dfc4f4bab7a1be10946b43b4e5ca0048265ff
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyhaversion/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pyhaversion/default.nix b/pkgs/development/python-modules/pyhaversion/default.nix
index 381ec45388bf..4fb28fb762dd 100644
--- a/pkgs/development/python-modules/pyhaversion/default.nix
+++ b/pkgs/development/python-modules/pyhaversion/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, isPy3k
 # propagatedBuildInputs
 , aiohttp
 , async-timeout
@@ -15,6 +16,9 @@ buildPythonPackage rec {
   pname = "pyhaversion";
   version = "3.3.0";
 
+  # needs aiohttp which is py3k-only
+  disabled = !isPy3k;
+
   src = fetchPypi {
     inherit pname version;
     sha256 = "376a1b232a26035bc82d64affa1c4f312d782234fe5453e8d0f9e1350a97be5b";
