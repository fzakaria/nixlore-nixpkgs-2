From: "nkalupahana" <avishkank@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/23] python3Packages.colcon-notification: init at 0.2.13
Date: Mon, 06 Dec 2021 19:45:58 +0000
Message-ID: <149113.patch.861d9678c827@nixpkgs.nixlore.dev>
In-Reply-To: <149113@nixpkgs.nixlore.dev>
References: <149113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149113/commits/861d9678c82727d2e2b48739c3ee6cd33394c7aa
X-GitHub-Login: nkalupahana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../colcon-notification/default.nix           | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/colcon-notification/default.nix

diff --git a/pkgs/development/python-modules/colcon-notification/default.nix b/pkgs/development/python-modules/colcon-notification/default.nix
new file mode 100644
index 000000000000..4d8c5650a4b3
--- /dev/null
+++ b/pkgs/development/python-modules/colcon-notification/default.nix
@@ -0,0 +1,25 @@
+{ lib, fetchgit, buildPythonPackage, colcon-core, notify2 }:
+
+buildPythonPackage rec {
+  pname = "colcon-notification";
+  version = "0.2.13";
+  src = fetchgit {
+    url = "https://github.com/colcon/colcon-notification.git";
+    rev = "refs/tags/${version}";
+    deepClone = true;
+    sha256 = "jCweisrItZnPmLiyns5F9n1WouzwabYwsuHs4RvJkhU=";
+  };
+
+  propagatedBuildInputs = [ colcon-core notify2 ];
+
+  # Tests are disabled because the only
+  # tests are flake8 and spellcheck, which aren't functional tests
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/colcon/colcon-notification";
+    description = "An extension for colcon-core to provide status notifications.";
+    maintainers = with maintainers; [ nkalupahana ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 469f8c6c906c..832c8ddcbeb0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1689,6 +1689,8 @@ in {
 
   colcon-metadata = callPackage ../development/python-modules/colcon-metadata { };
 
+  colcon-notification = callPackage ../development/python-modules/colcon-notification { };
+
   collections-extended = callPackage ../development/python-modules/collections-extended { };
 
   colorama = callPackage ../development/python-modules/colorama { };
