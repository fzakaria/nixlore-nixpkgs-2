From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.requests: rely on patched certifi
Date: Thu, 08 Dec 2022 21:48:27 +0000
Message-ID: <205191.patch.8b96eecde99f@nixpkgs.nixlore.dev>
In-Reply-To: <205191@nixpkgs.nixlore.dev>
References: <205191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205191/commits/8b96eecde99f01525865bc1c7b6426f3e625369f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The where() function in certifi has been patched to allow more consumers
of the certifi package to use the system ca-bundle.

(cherry picked from commit 8456141e25c6b2cc293ed6b147c2a0a2d01c2d0a)
---
 ...-Nix-default-CA-bundles-over-certifi.patch | 60 -------------------
 .../python-modules/requests/default.nix       |  5 --
 2 files changed, 65 deletions(-)
 delete mode 100644 pkgs/development/python-modules/requests/0001-Prefer-NixOS-Nix-default-CA-bundles-over-certifi.patch

diff --git a/pkgs/development/python-modules/requests/0001-Prefer-NixOS-Nix-default-CA-bundles-over-certifi.patch b/pkgs/development/python-modules/requests/0001-Prefer-NixOS-Nix-default-CA-bundles-over-certifi.patch
deleted file mode 100644
index de6a4b5c1b57..000000000000
--- a/pkgs/development/python-modules/requests/0001-Prefer-NixOS-Nix-default-CA-bundles-over-certifi.patch
+++ /dev/null
@@ -1,60 +0,0 @@
-From b36083efafec5a3c1c5864cd0b62367ddf3856ae Mon Sep 17 00:00:00 2001
-From: Keshav Kini <keshav.kini@gmail.com>
-Date: Sun, 16 May 2021 20:35:24 -0700
-Subject: [PATCH] Prefer NixOS/Nix default CA bundles over certifi
-
-Normally, requests gets its default CA bundle from the certifi
-package.  On NixOS and when using Nix on non-NixOS platforms, we would
-rather default to using our own certificate bundles controlled by the
-Nix/NixOS user.
-
-This commit overrides requests.certs.where(), which previously was
-just aliased to certifi.where(), so that now it does the following:
-
-- When run by Nix on non-NixOS, the environment variable
-  $NIX_SSL_CERT_FILE will point to the CA bundle we're using, so we
-  use that.
-
-- When running on NixOS, the CA bundle we're using has the static path
-  /etc/ssl/certs/ca-certificates.crt , so we use that.
-
-- Otherwise, we fall back to the original behavior of using certifi's
-  CA bundle.  Higher in the call stack, users of requests can also
-  explicitly specify a CA bundle to use, which overrides all this
-  logic.
----
- requests/certs.py | 18 +++++++++++++++++-
- 1 file changed, 17 insertions(+), 1 deletion(-)
-
-diff --git a/requests/certs.py b/requests/certs.py
-index d1a378d7..faf462b7 100644
---- a/requests/certs.py
-+++ b/requests/certs.py
-@@ -12,7 +12,23 @@ If you are packaging Requests, e.g., for a Linux distribution or a managed
- environment, you can change the definition of where() to return a separately
- packaged CA bundle.
- """
--from certifi import where
-+
-+import os
-+
-+import certifi
-+
-+
-+def where():
-+    nix_ssl_cert_file = os.getenv("NIX_SSL_CERT_FILE")
-+    if nix_ssl_cert_file and os.path.exists(nix_ssl_cert_file):
-+        return nix_ssl_cert_file
-+
-+    nixos_ca_bundle = "/etc/ssl/certs/ca-certificates.crt"
-+    if os.path.exists(nixos_ca_bundle):
-+        return nixos_ca_bundle
-+
-+    return certifi.where()
-+
- 
- if __name__ == '__main__':
-     print(where())
--- 
-2.31.1
-
diff --git a/pkgs/development/python-modules/requests/default.nix b/pkgs/development/python-modules/requests/default.nix
index 5eab25fa3e15..d7230c532eb2 100644
--- a/pkgs/development/python-modules/requests/default.nix
+++ b/pkgs/development/python-modules/requests/default.nix
@@ -27,11 +27,6 @@ buildPythonPackage rec {
     hash = "sha256-fFWZsQL+3apmHIJsVqtP7ii/0X9avKHrvj5/GdfJeYM=";
   };
 
-  patches = [
-    # Use the default NixOS CA bundle from the certifi package
-    ./0001-Prefer-NixOS-Nix-default-CA-bundles-over-certifi.patch
-  ];
-
   propagatedBuildInputs = [
     brotlicffi
     certifi
