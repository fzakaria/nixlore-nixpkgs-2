From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] python310Packages.requests: apply patch for CVE-2023-32681
Date: Sun, 04 Jun 2023 19:41:54 +0000
Message-ID: <235957.patch.a4dc8c49d5ca@nixpkgs.nixlore.dev>
In-Reply-To: <235957@nixpkgs.nixlore.dev>
References: <235957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235957/commits/a4dc8c49d5cac24b57eea71312cf6b11cc48022a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/psf/requests/security/advisories/GHSA-j8r2-6x86-q33q
---
 pkgs/development/python-modules/requests/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/requests/default.nix b/pkgs/development/python-modules/requests/default.nix
index 23506a63f1ae..5a1759f8e85a 100644
--- a/pkgs/development/python-modules/requests/default.nix
+++ b/pkgs/development/python-modules/requests/default.nix
@@ -30,6 +30,15 @@ buildPythonPackage rec {
     hash = "sha256-8uNKdfR0kBm7Dj7/tmaDYw5P/q91gZ+1G+vvG/Wu8Fk=";
   };
 
+  pathes = [
+    (fetchpatch {
+      # https://github.com/psf/requests/security/advisories/GHSA-j8r2-6x86-q33q
+      name = "CVE-2023-32681.patch";
+      url = "https://github.com/psf/requests/commit/74ea7cf7a6a27a4eeb2ae24e162bcc942a6706d5.patch";
+      hash = "sha256-x8NJfu9Qta0ieAjk1VQn9zNyARInEcjR4MPTFUwANTc=";
+    })
+  ];
+
   propagatedBuildInputs = [
     brotlicffi
     certifi
