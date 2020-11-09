From: =?utf-8?q?Guillaume_Ch=C3=A9rel?= <guillaume.cherel@iscpif.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.slugify: init at 0.0.1
Date: Mon, 09 Nov 2020 12:06:14 +0000
Message-ID: <103204.patch.b5122452956f@nixpkgs.nixlore.dev>
In-Reply-To: <103204@nixpkgs.nixlore.dev>
References: <103204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103204/commits/b5122452956f5d513bfb05d3ee2329468f3c49d8
X-GitHub-Login: guillaumecherel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/slugify/default.nix        | 19 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/python-modules/slugify/default.nix

diff --git a/pkgs/development/python-modules/slugify/default.nix b/pkgs/development/python-modules/slugify/default.nix
new file mode 100644
index 000000000000..379943d37a87
--- /dev/null
+++ b/pkgs/development/python-modules/slugify/default.nix
@@ -0,0 +1,19 @@
+{ stdenv, fetchPypi, buildPythonPackage, python, text-unidecode }:
+
+buildPythonPackage rec {
+    pname = "slugify";
+    version = "0.0.1";
+
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "0k2y4cc0zkh3lzsifdx5hidbpf36cwqbps1wdx9lfs8s3k0kqw65";
+    };
+
+    meta = with stdenv.lib; {
+      homepage = "https://github.com/zacharyvoase/slugify";
+      description = "A generic slugifier utility, inspired by Django’s slugify template filter.";
+      license = licenses.unlicense;
+      platforms = platforms.all;
+      maintainers = with maintainers; [  ];
+    };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 947e631a1c82..895fd384ffa3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6658,6 +6658,8 @@ in {
 
   slowaes = callPackage ../development/python-modules/slowaes { };
 
+  slugify = callPackage ../development/python-modules/slugify { };
+
   sly = callPackage ../development/python-modules/sly { };
 
   smartdc = callPackage ../development/python-modules/smartdc { };
