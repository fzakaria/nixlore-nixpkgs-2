From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.xyzservices: ignore network tests
Date: Sat, 20 May 2023 10:12:22 +0000
Message-ID: <232986.patch.59711a98395e@nixpkgs.nixlore.dev>
In-Reply-To: <232986@nixpkgs.nixlore.dev>
References: <232986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232986/commits/59711a98395e8d3b41ee4b599cd059b440c6da31
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xyzservices/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/xyzservices/default.nix b/pkgs/development/python-modules/xyzservices/default.nix
index aca00b20feba..5a03ed14fcbf 100644
--- a/pkgs/development/python-modules/xyzservices/default.nix
+++ b/pkgs/development/python-modules/xyzservices/default.nix
@@ -17,6 +17,11 @@ buildPythonPackage rec {
     hash = "sha256-M0K7pBDXlBKQ7tDlii5arbD3uXhj7EKDsoPEBu5yOig=";
   };
 
+  disabledTests = [
+    # requires network connections
+    "test_free_providers"
+  ];
+
   pythonImportsCheck = [
     "xyzservices.providers"
   ];
