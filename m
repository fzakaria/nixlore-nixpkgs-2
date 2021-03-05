From: =?utf-8?q?Vojt=C4=9Bch_K=C3=A1n=C4=9B?= <vojtech.kane@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] pantalaimon: 0.8.0 -> 0.9.1
Date: Fri, 05 Mar 2021 13:59:12 +0000
Message-ID: <115189.patch.56563927c6a6@nixpkgs.nixlore.dev>
In-Reply-To: <115189@nixpkgs.nixlore.dev>
References: <115189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115189/commits/56563927c6a6029864af44ef3dd8edb4dbd12e13
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/pantalaimon/default.nix      |  6 ++++--
 .../pantalaimon/update-matrix-nio.patch             | 13 +++++++++++++
 2 files changed, 17 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/applications/networking/instant-messengers/pantalaimon/update-matrix-nio.patch

diff --git a/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix b/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix
index 9c99741823aa..47f860d147d6 100644
--- a/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonApplication rec {
   pname = "pantalaimon";
-  version = "0.8.0";
+  version = "0.9.1";
 
   disabled = pythonOlder "3.6";
 
@@ -19,9 +19,11 @@ buildPythonApplication rec {
     owner = "matrix-org";
     repo = pname;
     rev = version;
-    sha256 = "0n86cdpw85qzlcr1ynvar0f0zbphmdz1jia9r75lmj07iw4r5hk9";
+    sha256 = "sha256-2pFJnFQFF1kXtZ1IF87+mOzYt8NalNxBfk1xDno8e0Q=";
   };
 
+  patches = [ ./update-matrix-nio.patch ];
+
   propagatedBuildInputs = [
     aiohttp
     appdirs
diff --git a/pkgs/applications/networking/instant-messengers/pantalaimon/update-matrix-nio.patch b/pkgs/applications/networking/instant-messengers/pantalaimon/update-matrix-nio.patch
new file mode 100644
index 000000000000..55bcddea57f7
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/pantalaimon/update-matrix-nio.patch
@@ -0,0 +1,13 @@
+diff --git a/setup.py b/setup.py
+index b9d3320..e0587f2 100644
+--- a/setup.py
++++ b/setup.py
+@@ -29,7 +29,7 @@ setup(
+         "cachetools >= 3.0.0",
+         "prompt_toolkit > 2, < 4",
+         "typing;python_version<'3.5'",
+-        "matrix-nio[e2e] >= 0.14, < 0.17"
++        "matrix-nio[e2e] >= 0.14, < 0.18"
+     ],
+     extras_require={
+         "ui": [
