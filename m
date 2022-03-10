From: "Jason O'Conal" <lovek323@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sabnzbd: use sabyenc3 4.0.0
Date: Thu, 10 Mar 2022 21:43:36 +0000
Message-ID: <163616.patch.87e4cb847d88@nixpkgs.nixlore.dev>
In-Reply-To: <163616@nixpkgs.nixlore.dev>
References: <163616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163616/commits/87e4cb847d88ae6dc0cf7f97817146e49a446b88
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SABnzbd requires `sabyenc3` at version `4.0.0`, but it was updated to `5.0.1`.
I've added a `sabyenc3_4` Python module so that we can require that explicitly
in the SABnzbd definition.

This fixes the error:

```
SABYenc disabled: no correct version found! (Found v5.0.1, expecting v4.0.0)
```
---
 .../python-modules/sabyenc3/4.x.nix           | 22 +++++++++++++++++++
 pkgs/servers/sabnzbd/default.nix              |  2 +-
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 25 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/sabyenc3/4.x.nix

diff --git a/pkgs/development/python-modules/sabyenc3/4.x.nix b/pkgs/development/python-modules/sabyenc3/4.x.nix
new file mode 100644
index 000000000000..edefca02710e
--- /dev/null
+++ b/pkgs/development/python-modules/sabyenc3/4.x.nix
@@ -0,0 +1,22 @@
+{ lib, fetchPypi, python3Packages }:
+
+python3Packages.buildPythonPackage rec {
+  pname = "sabyenc3";
+  version = "4.0.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-PwwQ2jChKIqh7jJ6E2hkqPquTDSN4MklghfJ+MkM0n0";
+  };
+
+  # tests are not included in pypi distribution
+  doCheck = false;
+
+  meta = {
+    description = "yEnc Decoding for Python 3";
+    homepage = "https://github.com/sabnzbd/sabyenc/";
+    license = lib.licenses.lgpl3;
+    maintainers = [ lib.maintainers.lovek323 ];
+  };
+
+}
diff --git a/pkgs/servers/sabnzbd/default.nix b/pkgs/servers/sabnzbd/default.nix
index 2dc2d76c891d..f934d5b5d4d7 100644
--- a/pkgs/servers/sabnzbd/default.nix
+++ b/pkgs/servers/sabnzbd/default.nix
@@ -17,7 +17,7 @@ let
     cryptography
     configobj
     feedparser
-    sabyenc3
+    sabyenc3_4
     puremagic
     guessit
     pysocks
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5ba7835d415e..1db59d8f226b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8917,6 +8917,8 @@ in {
 
   sabyenc3 = callPackage ../development/python-modules/sabyenc3 { };
 
+  sabyenc3_4 = callPackage ../development/python-modules/sabyenc3/4.x.nix { };
+
   sabyenc = callPackage ../development/python-modules/sabyenc { };
 
   sacn = callPackage ../development/python-modules/sacn { };
