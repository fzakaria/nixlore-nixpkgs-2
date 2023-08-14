From: "Gregor Kleen" <xpnfr@bouncy.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pynitrokey: fix build
Date: Mon, 14 Aug 2023 13:12:11 +0000
Message-ID: <249118.patch.4c2f1353b0b9@nixpkgs.nixlore.dev>
In-Reply-To: <249118@nixpkgs.nixlore.dev>
References: <249118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249118/commits/4c2f1353b0b9728183fb2b7b15a2e5646e32df53
X-GitHub-Login: gkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spsdk/default.nix | 1 +
 pkgs/tools/security/pynitrokey/default.nix        | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/spsdk/default.nix b/pkgs/development/python-modules/spsdk/default.nix
index 2177ebc97220..6dfc49b6d64d 100644
--- a/pkgs/development/python-modules/spsdk/default.nix
+++ b/pkgs/development/python-modules/spsdk/default.nix
@@ -57,6 +57,7 @@ buildPythonPackage rec {
     "pylink-square"
     "pyocd"
     "typing-extensions"
+    "cryptography"
   ];
 
   pythonRemoveDeps = [
diff --git a/pkgs/tools/security/pynitrokey/default.nix b/pkgs/tools/security/pynitrokey/default.nix
index b0a40fba9dcb..b505d424a404 100644
--- a/pkgs/tools/security/pynitrokey/default.nix
+++ b/pkgs/tools/security/pynitrokey/default.nix
@@ -51,6 +51,7 @@ buildPythonApplication rec {
     "python-dateutil"
     "spsdk"
     "typing_extensions"
+    "click"
   ];
 
   # libnitrokey is not propagated to users of the pynitrokey Python package.
