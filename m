From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.duckdb: build using `$NIX_BUILD_CORES`
Date: Wed, 02 Nov 2022 11:53:40 +0000
Message-ID: <199152.patch.523030c5bc73@nixpkgs.nixlore.dev>
In-Reply-To: <199152@nixpkgs.nixlore.dev>
References: <199152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199152/commits/523030c5bc7336f077ba20045aec5b2e1e00f541
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/duckdb/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/duckdb/default.nix b/pkgs/development/python-modules/duckdb/default.nix
index d7878bd6a44d..c61dfc9f4da4 100644
--- a/pkgs/development/python-modules/duckdb/default.nix
+++ b/pkgs/development/python-modules/duckdb/default.nix
@@ -19,6 +19,7 @@ buildPythonPackage rec {
 
   preConfigure = ''
     cd tools/pythonpkg
+    substituteInPlace setup.py --replace "multiprocessing.cpu_count()" "$NIX_BUILD_CORES"
   '';
 
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
