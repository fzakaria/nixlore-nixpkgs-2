From: "Jean-Philippe Bernardy" <jeanphilippe.bernardy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] pythonPackages.tensorboard-plugin-wit: init at 1.7.0
Date: Wed, 23 Sep 2020 04:29:46 +0000
Message-ID: <98522.patch.b34a22f3c296@nixpkgs.nixlore.dev>
In-Reply-To: <98522@nixpkgs.nixlore.dev>
References: <98522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98522/commits/b34a22f3c2961867d60dbca2f2f8b14a04eece48
X-GitHub-Login: mkg20001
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
index 10ab7ea94979..7c8622a0f33b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6906,6 +6906,8 @@ in {
 
   tensorboardx = callPackage ../development/python-modules/tensorboardx { };
 
+  tensorboard-plugin-wit = callPackage ../development/python-modules/tensorboard-plugin-wit { };
+
   tensorflow-bin_1 = callPackage ../development/python-modules/tensorflow/1/bin.nix {
     cudaSupport = pkgs.config.cudaSupport or false;
     inherit (pkgs.linuxPackages) nvidia_x11;
@@ -6943,6 +6945,8 @@ in {
 
   tensorflow-build = self.tensorflow-build_1;
 
+
+
   tensorflow-estimator_1 = callPackage ../development/python-modules/tensorflow-estimator/1 { };
 
   tensorflow-estimator_2 = callPackage ../development/python-modules/tensorflow-estimator/2 { };
