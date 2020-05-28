From: "Brandon Black" <freedom@reardencode.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] py-multihash: Accept base58 >=2.0 as dependency
Date: Thu, 28 May 2020 18:04:48 +0000
Message-ID: <89119.patch.0e6dadcd6197@nixpkgs.nixlore.dev>
In-Reply-To: <89119@nixpkgs.nixlore.dev>
References: <89119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89119/commits/0e6dadcd61972844b332db641eb74c1f944bbef3
X-GitHub-Login: reardencode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like py-multihash depends on base58 < 2.0 because it wants to
support python3.4, but base58 2.0 supports python >= 3.5 only. This
doesn't effect nixpkgs because we don't have python3.4.
---
 .../python-modules/py-multihash/default.nix         |  4 +++-
 .../python-modules/py-multihash/relax-base58.patch  | 13 +++++++++++++
 2 files changed, 16 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/py-multihash/relax-base58.patch

diff --git a/pkgs/development/python-modules/py-multihash/default.nix b/pkgs/development/python-modules/py-multihash/default.nix
index f81b7fb76440..e08fc9bc6d06 100644
--- a/pkgs/development/python-modules/py-multihash/default.nix
+++ b/pkgs/development/python-modules/py-multihash/default.nix
@@ -21,6 +21,8 @@ buildPythonPackage rec {
     sha256 = "f0ade4de820afdc4b4aaa40464ec86c9da5cae3a4578cda2daab4b0eb7e5b18d";
   };
 
+  patches = [ ./relax-base58.patch ];
+
   nativeBuildInputs = [
     pytestrunner
   ];
@@ -46,4 +48,4 @@ buildPythonPackage rec {
     license = licenses.mit;
     maintainers = with maintainers; [ rakesh4g ];
   };
-}
\ No newline at end of file
+}
diff --git a/pkgs/development/python-modules/py-multihash/relax-base58.patch b/pkgs/development/python-modules/py-multihash/relax-base58.patch
new file mode 100644
index 000000000000..e6e983319618
--- /dev/null
+++ b/pkgs/development/python-modules/py-multihash/relax-base58.patch
@@ -0,0 +1,13 @@
+diff --git a/setup.py b/setup.py
+index 8fbacf8..bb1affd 100644
+--- a/setup.py
++++ b/setup.py
+@@ -15,7 +15,7 @@ requirements = [
+     'varint>=1.0.2,<2.0',
+     'six>=1.10.0,<2.0',
+     'morphys>=1.0,<2.0',
+-    'base58>=1.0.2,<2.0',
++    'base58>=1.0.2,<3.0',
+ ]
+ 
+ setup_requirements = ['pytest-runner', ]
