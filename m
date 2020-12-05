From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] pythonPackages.pypugjs: 5.9.6 -> 5.9.7
Date: Sat, 05 Dec 2020 00:48:56 +0000
Message-ID: <105935.patch.2b8515d77067@nixpkgs.nixlore.dev>
In-Reply-To: <105935@nixpkgs.nixlore.dev>
References: <105935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105935/commits/2b8515d7706769d308326a74a734bb450f5f2310
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pypugjs/default.nix            | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pypugjs/default.nix b/pkgs/development/python-modules/pypugjs/default.nix
index 7919b735f34f..9e4e5d1c9935 100644
--- a/pkgs/development/python-modules/pypugjs/default.nix
+++ b/pkgs/development/python-modules/pypugjs/default.nix
@@ -3,26 +3,17 @@
 
 buildPythonPackage rec {
   pname = "pypugjs";
-  version = "5.9.6";
+  version = "5.9.7";
 
-  # No source tarball on PyPI
+  # PyPI source tarball is missing files
   # https://github.com/kakulukia/pypugjs/issues/68
   src = fetchFromGitHub {
     owner = "kakulukia";
     repo = pname;
     rev = "v${version}";
-    sha256 = "14hsl4jfzy5hf5qiwpjdy6vzzj9mvd2rvkcvjgciyz06vfccqd7y";
+    sha256 = "1wvl0n5c3xpani5yn1740f9yd72pjcqg7zy7sj4553m0mlwj9pvc";
   };
 
-  patches = [
-    # Allow newer pyramid versions
-    # https://github.com/kakulukia/pypugjs/pull/69
-    (fetchpatch {
-      url = "https://github.com/kakulukia/pypugjs/commit/2a77a59bee8526f7e3eb9d71c8241470dfff11f5.patch";
-      sha256 = "0d2bjh0f8hmbvmzi8ilj1xbpgszhhkapiql8yi0by2lrd525qspn";
-    })
-  ];
-
   propagatedBuildInputs = [ six chardet ];
   checkInputs = [ nose django jinja2 tornado pyramid pyramid_mako Mako ];
 
