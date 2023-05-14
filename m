From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] backgroundremover: init at 0.2.1
Date: Sun, 14 May 2023 23:07:44 +0000
Message-ID: <231950.patch.54421b01ce69@nixpkgs.nixlore.dev>
In-Reply-To: <231950@nixpkgs.nixlore.dev>
References: <231950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231950/commits/54421b01ce69b2d79f8c2ee82d4ed0b61520e485
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../backgroundremover/default.nix             | 77 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/development/python-modules/backgroundremover/default.nix

diff --git a/pkgs/development/python-modules/backgroundremover/default.nix b/pkgs/development/python-modules/backgroundremover/default.nix
new file mode 100644
index 000000000000..9a7b51379f2a
--- /dev/null
+++ b/pkgs/development/python-modules/backgroundremover/default.nix
@@ -0,0 +1,77 @@
+{ buildPythonPackage
+, certifi
+, charset-normalizer
+, fetchPypi
+, ffmpeg-python
+, filelock
+, filetype
+, gdown
+, hsh
+, idna
+, lib
+, more-itertools
+, moviepy
+, numpy
+, pillow
+, pymatting
+, pysocks
+, requests
+, scikitimage
+, scipy
+, six
+, torch
+, torchvision
+, tqdm
+, urllib3
+, waitress
+}:
+
+buildPythonPackage rec {
+  pname = "backgroundremover";
+
+  version = "0.2.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-hh+NSFy2NgvgpsnTcFORzFfW4ZxX96nP4u9O+OpZw7Y=";
+  };
+
+  propagatedBuildInputs = [
+    certifi
+    charset-normalizer
+    ffmpeg-python
+    filelock
+    filetype
+    gdown
+    hsh
+    idna
+    more-itertools
+    moviepy
+    numpy
+    pillow
+    pymatting
+    pysocks
+    requests
+    scikitimage
+    scipy
+    six
+    torch
+    torchvision
+    tqdm
+    urllib3
+    waitress
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description =
+      "BackgroundRemover is a command line tool to remove background from image and video, made by nadermx to power https://BackgroundRemoverAI.com";
+    platforms = platforms.all;
+    homepage = "https://github.com/nadermx/backgroundremover";
+    downloadPage = "https://github.com/nadermx/backgroundremover/releases";
+    license = licenses.mit;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 51d65f345e41..318354c3e5eb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1143,6 +1143,8 @@ self: super: with self; {
 
   bambi = callPackage ../development/python-modules/bambi { };
 
+  backgroundremover = callPackage ../development/python-modules/backgroundremover { };
+
   pad4pi = callPackage ../development/python-modules/pad4pi { };
 
   pulumi = callPackage ../development/python-modules/pulumi { inherit (pkgs) pulumi; };
