From: "Thilo Uttendorfer" <tlo@sengaya.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.rich: init at 8.0.0
Date: Sun, 11 Oct 2020 20:00:05 +0000
Message-ID: <100273.patch.6bb5ddc88f30@nixpkgs.nixlore.dev>
In-Reply-To: <100273@nixpkgs.nixlore.dev>
References: <100273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100273/commits/6bb5ddc88f30f0c59bf36a124f3b2e09b11fb645
X-GitHub-Login: sengaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rich/default.nix           | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/rich/default.nix

diff --git a/pkgs/development/python-modules/rich/default.nix b/pkgs/development/python-modules/rich/default.nix
new file mode 100644
index 000000000000..a8a86907dd51
--- /dev/null
+++ b/pkgs/development/python-modules/rich/default.nix
@@ -0,0 +1,24 @@
+{ lib, buildPythonPackage, fetchPypi, isPy27, typing-extensions, pygments, recommonmark, colorama }:
+
+buildPythonPackage rec {
+  pname = "rich";
+  version = "8.0.0";
+  disabled = isPy27;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "15yz7rcn5cjv233xcvka9vd573pwafl31s6z9ni54r8y4k926l0v";
+  };
+
+  propagatedBuildInputs = [ typing-extensions pygments recommonmark colorama ];
+
+  doCheck = false;
+  pythonImportsCheck = [ "rich" ];
+
+  meta = with lib; {
+    description = "Library for rich text and beautiful formatting in the terminal";
+    homepage = "https://github.com/willmcgugan/rich";
+    license = licenses.mit;
+    maintainers = [ maintainers.sengaya ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 91833d9d5fcd..ff704fb8141c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6180,6 +6180,8 @@ in {
 
   rhpl = disabledIf isPy3k (callPackage ../development/python-modules/rhpl { });
 
+  rich = callPackage ../development/python-modules/rich { };
+
   rig = callPackage ../development/python-modules/rig { };
 
   ripser = callPackage ../development/python-modules/ripser { };
