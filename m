From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] irrd: add patch for CVE-2023-29159
Date: Thu, 17 Aug 2023 18:07:34 +0000
Message-ID: <249784.patch.469955b2e167@nixpkgs.nixlore.dev>
In-Reply-To: <249784@nixpkgs.nixlore.dev>
References: <249784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249784/commits/469955b2e167f147425c6c1d1621e8a6ebe7d667
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

patch without added tests needed
---
 pkgs/servers/misc/irrd/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/servers/misc/irrd/default.nix b/pkgs/servers/misc/irrd/default.nix
index 1ba0c158331f..e18c3eeea29b 100644
--- a/pkgs/servers/misc/irrd/default.nix
+++ b/pkgs/servers/misc/irrd/default.nix
@@ -1,6 +1,7 @@
 { lib
 , python3
 , fetchPypi
+, fetchpatch
 , git
 , postgresql
 , postgresqlTestHook
@@ -21,6 +22,14 @@ let
       });
       starlette = prev.starlette.overridePythonAttrs (oldAttrs: rec {
         version = "0.20.4";
+        patches = [
+          (fetchpatch {
+            name = "CVE-2023-29159.no-tests.patch";
+            url = "https://github.com/encode/starlette/commit/1797de464124b090f10cf570441e8292936d63e3.patch";
+            excludes = ["tests/test_staticfiles.py"];
+            hash = "sha256-bFcbM7rbopot/Fh7y86zbPj+73mK3ml39JtJAykomKI=";
+          })
+        ];
         src = fetchPypi {
           inherit (oldAttrs) pname;
           inherit version;
