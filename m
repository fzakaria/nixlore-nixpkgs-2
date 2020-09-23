From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] tensorflow-bin_2: 2.2.0 -> 2.3.0
Date: Wed, 23 Sep 2020 04:29:48 +0000
Message-ID: <98522.patch.0dfff107703d@nixpkgs.nixlore.dev>
In-Reply-To: <98522@nixpkgs.nixlore.dev>
References: <98522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98522/commits/0dfff107703d5a5c0ce7dbe217e41ac2aec05fab
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tensorflow/2/bin.nix       |  7 ++-
 .../tensorflow/2/binary-hashes.nix            | 50 ++++++++++++-------
 .../python-modules/tensorflow/2/prefetcher.sh | 19 ++-----
 3 files changed, 42 insertions(+), 34 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow/2/bin.nix b/pkgs/development/python-modules/tensorflow/2/bin.nix
index 8ad494727f59..e2fd03f43de4 100644
--- a/pkgs/development/python-modules/tensorflow/2/bin.nix
+++ b/pkgs/development/python-modules/tensorflow/2/bin.nix
@@ -55,7 +55,7 @@ in buildPythonPackage {
   inherit (packages) version;
   format = "wheel";
 
-  disabled = ! isPy3k || isPy38;
+  disabled = ! isPy3k;
 
   src = let
     pyVerNoDot = lib.strings.stringAsChars (x: if x == "." then "" else x) python.pythonVersion;
@@ -103,6 +103,11 @@ in buildPythonPackage {
     substituteInPlace ./unpacked/tensorflow*/tensorflow/tools/pip_package/setup.py --replace "scipy == 1.4.1" "scipy >= 1.4.1"
     substituteInPlace ./unpacked/tensorflow*/tensorflow_*.dist-info/METADATA --replace "scipy (==1.4.1)" "scipy (>=1.4.1)"
 
+    # Tensorflow has a hard dependency on gast==0.3.3, but we relax it to
+    # whatev gast version is avail
+    substituteInPlace ./unpacked/tensorflow*/tensorflow/tools/pip_package/setup.py --replace "gast == 0.3.3" "gast == ${gast.version}"
+    substituteInPlace ./unpacked/tensorflow*/tensorflow_*.dist-info/METADATA --replace "gast (==0.3.3)" "gast (==${gast.version})"
+
     # Pack the wheel file back up.
     wheel pack ./unpacked/tensorflow*
 
diff --git a/pkgs/development/python-modules/tensorflow/2/binary-hashes.nix b/pkgs/development/python-modules/tensorflow/2/binary-hashes.nix
index 219fd5862d36..4b8d37a7df5a 100644
--- a/pkgs/development/python-modules/tensorflow/2/binary-hashes.nix
+++ b/pkgs/development/python-modules/tensorflow/2/binary-hashes.nix
@@ -1,39 +1,51 @@
 {
-version = "2.2.0";
+version = "2.3.1";
 linux_py_35_gpu = {
-  url = "https://storage.googleapis.com/tensorflow/linux/gpu/tensorflow_gpu-2.2.0-cp35-cp35m-manylinux2010_x86_64.whl";
-  sha256 = "1i091m4pwsvrjdqdqw3czpfqbp3c4lpnngd60hkr01d52cmzmlrw";
+  url = "https://storage.googleapis.com/tensorflow/linux/gpu/tensorflow_gpu-2.3.0-cp35-cp35m-manylinux2010_x86_64.whl";
+  sha256 = "1dl88c7626ivrbxvy04d30shfay0dn357czy83d5x0531adlx5cv";
 };
 linux_py_35_cpu = {
-  url = "https://storage.googleapis.com/tensorflow/linux/cpu/tensorflow_cpu-2.2.0-cp35-cp35m-manylinux2010_x86_64.whl";
-  sha256 = "11i3vysnx3rg8s2x1rzdd7n20l2vkfl04261a96c3ap536lhn5rz";
+  url = "https://storage.googleapis.com/tensorflow/linux/cpu/tensorflow_cpu-2.3.0-cp35-cp35m-manylinux2010_x86_64.whl";
+  sha256 = "1sjzayigf0k2qyli4m7fyzinxx83r0xbc660yc1c1qd59bq2vpc2";
 };
 linux_py_36_gpu = {
-  url = "https://storage.googleapis.com/tensorflow/linux/gpu/tensorflow_gpu-2.2.0-cp36-cp36m-manylinux2010_x86_64.whl";
-  sha256 = "0f7gbw4hqzi4cr7q0ski424jly4pfik76cj59z5c31vrhk2pzczh";
+  url = "https://storage.googleapis.com/tensorflow/linux/gpu/tensorflow_gpu-2.3.0-cp36-cp36m-manylinux2010_x86_64.whl";
+  sha256 = "0rwahkmz1wxh9xjn3zvbfvnmvi6n1z9jlimab0y0apar7fgh5b7q";
 };
 linux_py_36_cpu = {
-  url = "https://storage.googleapis.com/tensorflow/linux/cpu/tensorflow_cpu-2.2.0-cp36-cp36m-manylinux2010_x86_64.whl";
-  sha256 = "1dcc0c7wk9pdhf7gw1mx71n4anjmvnmdaj3lg04kphjc14xnbb18";
+  url = "https://storage.googleapis.com/tensorflow/linux/cpu/tensorflow_cpu-2.3.0-cp36-cp36m-manylinux2010_x86_64.whl";
+  sha256 = "1nxn23bk0cl8pcnz1xs4yrc3nvihh9rvr6cwxmwyvzs6x6l8dgw4";
 };
 linux_py_37_gpu = {
-  url = "https://storage.googleapis.com/tensorflow/linux/gpu/tensorflow_gpu-2.2.0-cp37-cp37m-manylinux2010_x86_64.whl";
-  sha256 = "0rh0cs54aczab8xxs8npggq66kzkyilidd3vzilslx5saz0qssac";
+  url = "https://storage.googleapis.com/tensorflow/linux/gpu/tensorflow_gpu-2.3.0-cp37-cp37m-manylinux2010_x86_64.whl";
+  sha256 = "1gv0c59n5agrr8b1wq39kkp88pbhxiw5qg226qfcb6pyjmi5a8fd";
 };
 linux_py_37_cpu = {
-  url = "https://storage.googleapis.com/tensorflow/linux/cpu/tensorflow_cpu-2.2.0-cp37-cp37m-manylinux2010_x86_64.whl";
-  sha256 = "0ic6dp7ci15j0i7dlc36zqfjxkwl6dy6bzgnww7lwqmd3gbyl8hz";
+  url = "https://storage.googleapis.com/tensorflow/linux/cpu/tensorflow_cpu-2.3.0-cp37-cp37m-manylinux2010_x86_64.whl";
+  sha256 = "1yhvmk2kja1cq1b8b0ay78pgnrkjpkxq0bh1rijl64v15hnvi9yz";
+};
+linux_py_38_gpu = {
+  url = "https://storage.googleapis.com/tensorflow/linux/gpu/tensorflow_gpu-2.3.0-cp38-cp38-manylinux2010_x86_64.whl";
+  sha256 = "0q9hcv5pjf6995ygmwhghrp5nb9dh3bvhlxczw29aq0yz2gzq8pk";
+};
+linux_py_38_cpu = {
+  url = "https://storage.googleapis.com/tensorflow/linux/cpu/tensorflow_cpu-2.3.0-cp38-cp38-manylinux2010_x86_64.whl";
+  sha256 = "1f05p9x15v42dpyxq642v8778k8jdvmry5xd39kmbp2yc57sbh73";
 };
 mac_py_35_cpu = {
-  url = "https://storage.googleapis.com/tensorflow/mac/cpu/tensorflow-2.2.0-cp35-cp35m-macosx_10_6_intel.whl";
-  sha256 = "0jc1rcb4fd8jz4laicxnp31fm4slb5ybbr9xb1wqlngnrm3ppmky";
+  url = "https://storage.googleapis.com/tensorflow/mac/cpu/tensorflow-2.3.0-cp35-cp35m-macosx_10_6_intel.whl";
+  sha256 = "179vdlx1jmjlbxjp3jm4bs34kqsjcdigwn71cglrj0g28klx9yn6";
 };
 mac_py_36_cpu = {
-  url = "https://storage.googleapis.com/tensorflow/mac/cpu/tensorflow-2.2.0-cp36-cp36m-macosx_10_9_x86_64.whl";
-  sha256 = "0kp5w5h36w3bwsbg9ar4rfbwbmjcgbpkcavf8w3hijy3x5p4hdb7";
+  url = "https://storage.googleapis.com/tensorflow/mac/cpu/tensorflow-2.3.0-cp36-cp36m-macosx_10_9_x86_64.whl";
+  sha256 = "1bifgv1pypkvdmj72mp0nxqs01m2g4idm6npg71l37rsrw1rjsdi";
 };
 mac_py_37_cpu = {
-  url = "https://storage.googleapis.com/tensorflow/mac/cpu/tensorflow-2.2.0-cp37-cp37m-macosx_10_9_x86_64.whl";
-  sha256 = "14wwlfaya7mpy56wb5w0hhjakqwkjry7i6fssn3cnm7xbkycfcn3";
+  url = "https://storage.googleapis.com/tensorflow/mac/cpu/tensorflow-2.3.0-cp37-cp37m-macosx_10_9_x86_64.whl";
+  sha256 = "19v2jb10wi80665mcpwcdlz6yr931fm14zv7qyzws22lhyz0zyqc";
+};
+mac_py_38_cpu = {
+  url = "https://storage.googleapis.com/tensorflow/mac/cpu/tensorflow-2.3.0-cp38-cp38-macosx_10_14_x86_64.whl";
+  sha256 = "1pwsbq89133mg8zc907xb2517mhnfvwaw0vbprnxb7nin9wxkj24";
 };
 }
diff --git a/pkgs/development/python-modules/tensorflow/2/prefetcher.sh b/pkgs/development/python-modules/tensorflow/2/prefetcher.sh
index 0ed44ec0c75b..dbcf46499f9f 100755
--- a/pkgs/development/python-modules/tensorflow/2/prefetcher.sh
+++ b/pkgs/development/python-modules/tensorflow/2/prefetcher.sh
@@ -1,28 +1,19 @@
 #!/usr/bin/env bash
 
-version=2.2.0
+version=$(curl -s https://pypi.org/project/tensorflow/ | grep -A1 'release__version' | grep -v 'release__version'  | head -n 1 | sed "s| ||g")
 
 # List of binary wheels for Tensorflow.  The most recent versions can be found
 # on the following page:
 # https://www.tensorflow.org/install/pip?lang=python3#package-location
-url_and_key_list=(
-  "linux_py_35_gpu https://storage.googleapis.com/tensorflow/linux/gpu/tensorflow_gpu-${version}-cp35-cp35m-manylinux2010_x86_64.whl"
-  "linux_py_35_cpu https://storage.googleapis.com/tensorflow/linux/cpu/tensorflow_cpu-${version}-cp35-cp35m-manylinux2010_x86_64.whl"
-  "linux_py_36_gpu https://storage.googleapis.com/tensorflow/linux/gpu/tensorflow_gpu-${version}-cp36-cp36m-manylinux2010_x86_64.whl"
-  "linux_py_36_cpu https://storage.googleapis.com/tensorflow/linux/cpu/tensorflow_cpu-${version}-cp36-cp36m-manylinux2010_x86_64.whl"
-  "linux_py_37_gpu https://storage.googleapis.com/tensorflow/linux/gpu/tensorflow_gpu-${version}-cp37-cp37m-manylinux2010_x86_64.whl"
-  "linux_py_37_cpu https://storage.googleapis.com/tensorflow/linux/cpu/tensorflow_cpu-${version}-cp37-cp37m-manylinux2010_x86_64.whl"
-  "mac_py_35_cpu https://storage.googleapis.com/tensorflow/mac/cpu/tensorflow-${version}-cp35-cp35m-macosx_10_6_intel.whl"
-  "mac_py_36_cpu https://storage.googleapis.com/tensorflow/mac/cpu/tensorflow-${version}-cp36-cp36m-macosx_10_9_x86_64.whl"
-  "mac_py_37_cpu https://storage.googleapis.com/tensorflow/mac/cpu/tensorflow-${version}-cp37-cp37m-macosx_10_9_x86_64.whl"
-)
 
 hashfile=binary-hashes.nix
 rm -f $hashfile
 echo "{" >> $hashfile
 echo "version = \"$version\";" >> $hashfile
 
-for url_and_key in "${url_and_key_list[@]}"; do
+# this big ol mess really just does a regex match and then takes some of the groups
+curl -s https://www.tensorflow.org/install/pip?lang=python3#package-location | grep storage | grep -o "https.*whl" | sed -r "s|(.+tensorflow\/([a-z]+)\/([a-z]+)\/.+cp([0-9][0-9]).+)|\2_py_\4_\3 \1|g" | grep -v "windows" | grep -v "raspberrypi" |
+(while read url_and_key; do
   key=$(echo "$url_and_key" | cut -d' ' -f1)
   url=$(echo "$url_and_key" | cut -d' ' -f2)
 
@@ -35,7 +26,7 @@ for url_and_key in "${url_and_key_list[@]}"; do
   echo "};" >> $hashfile
 
   echo
-done
+done)
 
 echo "}" >> $hashfile
 echo "done."
