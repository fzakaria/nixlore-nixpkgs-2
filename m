From: "Lars Rasmusson" <Lars.Rasmusson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.fluids: init at 1.0.22
Date: Wed, 28 Dec 2022 17:11:23 +0000
Message-ID: <208130.patch.55d9e3adc60c@nixpkgs.nixlore.dev>
In-Reply-To: <208130@nixpkgs.nixlore.dev>
References: <208130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208130/commits/55d9e3adc60c4df1de22e6d5bc855d237458c3e1
X-GitHub-Login: larsr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fluids/default.nix         | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/fluids/default.nix

diff --git a/pkgs/development/python-modules/fluids/default.nix b/pkgs/development/python-modules/fluids/default.nix
new file mode 100644
index 000000000000..b1b082dbf5ac
--- /dev/null
+++ b/pkgs/development/python-modules/fluids/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, numpy
+, scipy
+, pint
+}:
+
+buildPythonPackage rec {
+  pname = "fluids";
+  version = "1.0.22";
+
+  src = fetchFromGitHub {
+      owner = "CalebBell";
+      repo = "fluids";
+      rev = "refs/tags/${version}";
+      hash = "sha256-aMxnjFaWTnDCDnJrjlqInh/OH+EGxSCNIrHxE2MKIwU=";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+    scipy
+    pint
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/CalebBell/fluids";
+    description = "Software for engineers and technicians working in the fields of chemical, mechanical, or civil engineering.";
+    license = licenses.mit;
+    maintainers = with maintainers; [ larsr ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d47835b1568e..e12db0f4539d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3471,6 +3471,8 @@ self: super: with self; {
 
   flufl_lock = callPackage ../development/python-modules/flufl/lock.nix { };
 
+  fluids = callPackage ../development/python-modules/fluids { };
+
   flux-led = callPackage ../development/python-modules/flux-led { };
 
   flynt = callPackage ../development/python-modules/flynt { };
