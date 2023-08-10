From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python310Packages.awkward: relax numba version
Date: Thu, 10 Aug 2023 08:12:32 +0000
Message-ID: <248314.patch.325f88370f97@nixpkgs.nixlore.dev>
In-Reply-To: <248314@nixpkgs.nixlore.dev>
References: <248314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248314/commits/325f88370f97c16892e19fbe5ee6ccf2fcc7bcc2
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/awkward/default.nix           |  6 ++++++
 .../awkward/relax-numba-version.patch            | 16 ++++++++++++++++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/awkward/relax-numba-version.patch

diff --git a/pkgs/development/python-modules/awkward/default.nix b/pkgs/development/python-modules/awkward/default.nix
index 27bd89a039f2..78969ed55959 100644
--- a/pkgs/development/python-modules/awkward/default.nix
+++ b/pkgs/development/python-modules/awkward/default.nix
@@ -24,6 +24,12 @@ buildPythonPackage rec {
     hash = "sha256-v06mYdoP/WfIfz6x6+MJvS4YOsTsyWqhCyAykZ1d5v4=";
   };
 
+  patches = [
+    # the version of numba may not be set correctly until the next release, 0.58
+    # see the comment of https://github.com/NixOS/nixpkgs/pull/247678
+    ./relax-numba-version.patch
+  ];
+
   nativeBuildInputs = [
     hatch-fancy-pypi-readme
     hatchling
diff --git a/pkgs/development/python-modules/awkward/relax-numba-version.patch b/pkgs/development/python-modules/awkward/relax-numba-version.patch
new file mode 100644
index 000000000000..1be11a7df463
--- /dev/null
+++ b/pkgs/development/python-modules/awkward/relax-numba-version.patch
@@ -0,0 +1,16 @@
+diff --git a/src/awkward/numba.py b/src/awkward/numba.py
+index 12664116..948dbf60 100644
+--- a/src/awkward/numba.py
++++ b/src/awkward/numba.py
+@@ -28,11 +28,6 @@ conda install numba"""
+         ) from err
+ 
+     if not _has_checked_version:
+-        if parse_version(numba.__version__) < parse_version("0.50"):
+-            raise ImportError(
+-                "Awkward Array can only work with numba 0.50 or later "
+-                "(you have version {})".format(numba.__version__)
+-            )
+         _has_checked_version = True
+ 
+     _register()
