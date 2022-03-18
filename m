From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/37] python3Packages.httpx-socks: disable tests
Date: Fri, 18 Mar 2022 00:09:47 +0000
Message-ID: <164656.patch.56c7fa2e59fc@nixpkgs.nixlore.dev>
In-Reply-To: <164656@nixpkgs.nixlore.dev>
References: <164656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164656/commits/56c7fa2e59fc77fac4ead9a853c7c0654814b58a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/httpx-socks/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/httpx-socks/default.nix b/pkgs/development/python-modules/httpx-socks/default.nix
index f73d81cc6aaa..2a5722ad04fc 100644
--- a/pkgs/development/python-modules/httpx-socks/default.nix
+++ b/pkgs/development/python-modules/httpx-socks/default.nix
@@ -38,6 +38,9 @@ buildPythonPackage rec {
     trio
   ];
 
+  # tests hang and fail at https urls
+  doCheck = false;
+
   checkInputs = [
     flask
     pytest-asyncio
