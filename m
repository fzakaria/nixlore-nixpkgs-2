From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Fix #91570 cassandra driver
Date: Sat, 27 Jun 2020 13:29:55 +0000
Message-ID: <91662.c650561537@nixpkgs.nixlore.dev>
In-Reply-To: <91662@nixpkgs.nixlore.dev>
References: <91662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91662#issuecomment-650561537
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to `nix-bisect`, this is the first bad commit:
```
commit b0d75c3403f9887728f9fd315b52c4f3d829a41a (HEAD, refs/bisect/bad)
Author: Frederik Rietdijk <fridh@fridh.nl>
Date:   Sat Jun 6 08:47:00 2020 +0200

    python: cassandra-driver: 3.20.2 -> 3.23.0

diff --git pkgs/development/python-modules/cassandra-driver/default.nix pkgs/development/python-modules/cassandra-driver/default.nix
index 6fe80e16e12..7829afa83f9 100644
--- pkgs/development/python-modules/cassandra-driver/default.nix
+++ pkgs/development/python-modules/cassandra-driver/default.nix
@@ -15,11 +15,11 @@
 
 buildPythonPackage rec {
   pname = "cassandra-driver";
-  version = "3.20.2";
+  version = "3.23.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "03nycyn5nd1pnrg6fffq3wcjqnw13lgja137zq5zszx68mc15wnl";
+    sha256 = "a3b075bfd36677024b1dcf55a561fac161fc4f4065f01557b21a0b02ebad05c2";
   };
```
