From: "Joel" <joel@joel.tokyo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pywlroots: 0.14.12 -> 0.15.3
Date: Tue, 25 Jan 2022 03:04:09 +0000
Message-ID: <156651.patch.4389478d041b@nixpkgs.nixlore.dev>
In-Reply-To: <156651@nixpkgs.nixlore.dev>
References: <156651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156651/commits/4389478d041bcc3c204cdfa8b730b272a9781616
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/flacjacket/pywlroots/compare/v0.14.12...v0.15.3
---
 pkgs/development/python-modules/pywlroots/default.nix | 7 +++++--
 pkgs/top-level/python-packages.nix                    | 4 +---
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pywlroots/default.nix b/pkgs/development/python-modules/pywlroots/default.nix
index 901161d634fe..cba6885c4604 100644
--- a/pkgs/development/python-modules/pywlroots/default.nix
+++ b/pkgs/development/python-modules/pywlroots/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, pythonOlder
 , python
 , cffi
 , pkg-config
@@ -17,11 +18,13 @@
 
 buildPythonPackage rec {
   pname = "pywlroots";
-  version = "0.14.12";
+  version = "0.15.3";
+
+  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "80v1kuiYL3OdtDVJj0EvgrO9x1eN8xxUyRuI4Wb4giI=";
+    sha256 = "09hsvfafnx1d3xp2pic21bbc5lc1w315ap6w5vch3fla7s4dw8dh";
   };
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ee34016a6f8e..b912606c7229 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8272,9 +8272,7 @@ in {
 
   pywizlight = callPackage ../development/python-modules/pywizlight { };
 
-  pywlroots = callPackage ../development/python-modules/pywlroots {
-    wlroots = pkgs.wlroots_0_14;
-  };
+  pywlroots = callPackage ../development/python-modules/pywlroots { };
 
   pyxattr = callPackage ../development/python-modules/pyxattr { };
 
