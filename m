From: "Jean-Philippe Bernardy" <jeanphilippe.bernardy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pythonPackages.tensorboard-plugin-wit: init at 1.7.0
Date: Tue, 18 Aug 2020 07:40:07 +0000
Message-ID: <95736.patch.5b3cb24d9703@nixpkgs.nixlore.dev>
In-Reply-To: <95736@nixpkgs.nixlore.dev>
References: <95736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95736/commits/5b3cb24d97031e08beafa65f12592a36aed4051d
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tensorboard-plugin-wit/default.nix        | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/tensorboard-plugin-wit/default.nix

diff --git a/pkgs/development/python-modules/tensorboard-plugin-wit/default.nix b/pkgs/development/python-modules/tensorboard-plugin-wit/default.nix
new file mode 100644
index 000000000000..c2dbbe869ff1
--- /dev/null
+++ b/pkgs/development/python-modules/tensorboard-plugin-wit/default.nix
@@ -0,0 +1,28 @@
+{ buildPythonPackage
+, fetchPypi
+, lib
+, isPy3k
+}:
+
+buildPythonPackage rec {
+  version = "1.7.0";
+  pname = "tensorboard_plugin_wit";
+  format = "wheel";
+
+  disabled = ! isPy3k;
+
+  src = fetchPypi {
+    inherit pname version format;
+    python = "py3";
+    abi = "none";
+    platform = "any";
+    sha256 = "0nv855qm2fav70lndsrv810pqgg41sbmd70fk86wk18ih825yxzf";
+  };
+
+  meta = {
+    homepage = https://github.com/tensorflow/addons;
+    description = "Useful extra functionality for TensorFlow 2.x maintained by SIG-addons";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ vladmaraev ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 29e23ce83b6b..3013e0aedbcb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6801,6 +6801,8 @@ in {
 
   tensorboardx = callPackage ../development/python-modules/tensorboardx { };
 
+  tensorboard-plugin-wit = callPackage ../development/python-modules/tensorboard-plugin-wit { };
+
   tensorflow-bin_1 = callPackage ../development/python-modules/tensorflow/1/bin.nix {
     cudaSupport = pkgs.config.cudaSupport or false;
     inherit (pkgs.linuxPackages) nvidia_x11;
@@ -6839,6 +6841,8 @@ in {
 
   tensorflow-build = self.tensorflow-build_1;
 
+
+
   tensorflow-estimator_1 = callPackage ../development/python-modules/tensorflow-estimator/1 { };
 
   tensorflow-estimator_2 = callPackage ../development/python-modules/tensorflow-estimator/2 { };
