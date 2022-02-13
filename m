From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.greeclimate: 1.0.2 -> 1.0.3
Date: Sun, 13 Feb 2022 19:44:21 +0000
Message-ID: <159886.patch.c56fe836e60b@nixpkgs.nixlore.dev>
In-Reply-To: <159886@nixpkgs.nixlore.dev>
References: <159886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159886/commits/c56fe836e60b1e95f9bfeccb770c4d8ce87d2484
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cmroche/greeclimate/releases/tag/v1.0.3
---
 .../development/python-modules/greeclimate/default.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/greeclimate/default.nix b/pkgs/development/python-modules/greeclimate/default.nix
index 408fd93f1f6e..6fbefe827b45 100644
--- a/pkgs/development/python-modules/greeclimate/default.nix
+++ b/pkgs/development/python-modules/greeclimate/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "greeclimate";
-  version = "1.0.2";
+  version = "1.0.3";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
@@ -19,15 +19,9 @@ buildPythonPackage rec {
     owner = "cmroche";
     repo = "greeclimate";
     rev = "v${version}";
-    hash = "sha256-Y8IgqrU8zzV020qwyyb57Tp2j7laQ3JsCOCYBuf8vsQ=";
+    hash = "sha256-z8X/AZx5Vam7nqYTjhhyXz7E23Crf5vLlNhWXLGSMcs=";
   };
 
-  postPatch = ''
-    # upstream issue for proper solution https://github.com/cmroche/greeclimate/issues/46
-    substituteInPlace setup.py \
-      --replace 'name="greeclimate",' 'name="greeclimate",version="${version}",'
-  '';
-
   propagatedBuildInputs = [
     netifaces
     pycryptodome
