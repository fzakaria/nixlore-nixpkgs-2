From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] worldengine-cli: fix for recent numpy
Date: Mon, 28 Aug 2023 13:57:25 +0000
Message-ID: <251973.patch.26b8c3344a01@nixpkgs.nixlore.dev>
In-Reply-To: <251973@nixpkgs.nixlore.dev>
References: <251973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251973/commits/26b8c3344a01bac3adb9a6e2bfe73c19342ba832
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20230828135725.5Mduo1uYt5jBJUg532AInmwH8zA-VLq4qyuj-_AGUjY@z>

---
 .../python-modules/worldengine/default.nix          |  4 ++++
 .../python-modules/worldengine/numpy-sequence.patch | 13 +++++++++++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/development/python-modules/worldengine/numpy-sequence.patch

diff --git a/pkgs/development/python-modules/worldengine/default.nix b/pkgs/development/python-modules/worldengine/default.nix
index 32c69b001249..c02192bc2a74 100644
--- a/pkgs/development/python-modules/worldengine/default.nix
+++ b/pkgs/development/python-modules/worldengine/default.nix
@@ -35,6 +35,10 @@ buildPythonPackage rec {
     ln -s ${src-data} worldengine-data
   '';
 
+  patches = [
+    ./numpy-sequence.patch
+  ];
+
   propagatedBuildInputs = [
     gdal
     h5py
diff --git a/pkgs/development/python-modules/worldengine/numpy-sequence.patch b/pkgs/development/python-modules/worldengine/numpy-sequence.patch
new file mode 100644
index 000000000000..0b2db5ddfae7
--- /dev/null
+++ b/pkgs/development/python-modules/worldengine/numpy-sequence.patch
@@ -0,0 +1,13 @@
+diff --git a/worldengine/image_io.py b/worldengine/image_io.py
+index 32295a8..0b77776 100644
+--- a/worldengine/image_io.py
++++ b/worldengine/image_io.py
+@@ -234,7 +234,7 @@ class PNGReader(object):
+         self.width = pngdata[0]
+         self.height = pngdata[1]
+ 
+-        self.array = numpy.vstack(map(numpy.uint16, pngdata[2]))  # creates a 2-dimensional array (flat pixels)
++        self.array = numpy.vstack(tuple(map(numpy.uint16, pngdata[2])))  # creates a 2-dimensional array (flat pixels)
+         if pngdata[3]['planes'] > 1:  # 'unflatten' the pixels
+             self.array = self.array.reshape(self.height, self.width, -1)  # height, width, depth (-1 = automatic)
+ 
