From: "Rehno Lindeque" <errantkid@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tensorflow-tensorboard: 2.6.0 -> 2.8.0
Date: Fri, 18 Mar 2022 16:01:00 +0000
Message-ID: <164730.patch.e6997a4c433c@nixpkgs.nixlore.dev>
In-Reply-To: <164730@nixpkgs.nixlore.dev>
References: <164730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164730/commits/e6997a4c433c117563443952e5de5cd4265d0065
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tensorflow-tensorboard/default.nix        | 20 +++----------------
 1 file changed, 3 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow-tensorboard/default.nix b/pkgs/development/python-modules/tensorflow-tensorboard/default.nix
index ceebad2a4769..76a9e5911f75 100644
--- a/pkgs/development/python-modules/tensorflow-tensorboard/default.nix
+++ b/pkgs/development/python-modules/tensorflow-tensorboard/default.nix
@@ -23,32 +23,18 @@
 
 buildPythonPackage rec {
   pname = "tensorflow-tensorboard";
-  version = "2.6.0";
+  version = "2.8.0";
   format = "wheel";
-  disabled = pythonOlder "3.6" || pythonAtLeast "3.10";
+  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     pname = "tensorboard";
     inherit version format;
     dist = "py3";
     python = "py3";
-    sha256 = "sha256-99rEzftS0UyeP3RYXOKq+OYgNiCoZOUfr4SYiwn3u9s=";
+    sha256 = "sha256:1vqd2w2z1pdkls6yc6yf5b7av4hp62zbs8s9c3r7k42f8bj3i8v5";
   };
 
-  postPatch = ''
-    chmod u+rwx -R ./dist
-    pushd dist
-    wheel unpack --dest unpacked ./*.whl
-    pushd unpacked/tensorboard-${version}
-
-    substituteInPlace tensorboard-${version}.dist-info/METADATA \
-      --replace "google-auth (<2,>=1.6.3)" "google-auth (<3,>=1.6.3)"
-
-    popd
-    wheel pack ./unpacked/tensorboard-${version}
-    popd
-  '';
-
   propagatedBuildInputs = [
     absl-py
     grpcio
