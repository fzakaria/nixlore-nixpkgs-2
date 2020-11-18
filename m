From: "Vincent Haupert" <mail@vincent-haupert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pyupgrade: init at 2.7.4
Date: Wed, 18 Nov 2020 12:28:37 +0000
Message-ID: <104156.patch.785c306b509c@nixpkgs.nixlore.dev>
In-Reply-To: <104156@nixpkgs.nixlore.dev>
References: <104156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104156/commits/785c306b509c42593ac64837f83c906ae09e1dca
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyupgrade/default.nix      | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyupgrade/default.nix

diff --git a/pkgs/development/python-modules/pyupgrade/default.nix b/pkgs/development/python-modules/pyupgrade/default.nix
new file mode 100644
index 000000000000..4f7a8ddcf76f
--- /dev/null
+++ b/pkgs/development/python-modules/pyupgrade/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, isPy27
+, fetchFromGitHub
+, buildPythonPackage
+, pytestCheckHook
+, tokenize-rt
+}:
+
+buildPythonPackage rec {
+  pname = "pyupgrade";
+  version = "2.7.4";
+  disabled = isPy27;
+
+  src = fetchFromGitHub {
+    owner = "asottile";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0mqsp284db8vb1v7xa3g88vfnn76jv3wn6djimig5w7icqgjyq3z";
+  };
+
+  propagatedBuildInputs = [ tokenize-rt ];
+
+  checkInputs = [ pytestCheckHook ];
+
+  meta = with lib; {
+    homepage = "https://github.com/asottile/pyupgrade";
+    description = "A tool (and pre-commit hook) to automatically upgrade syntax for newer versions of the language.";
+    platforms = with platforms; linux ++ darwin;
+    license = licenses.mit;
+    maintainers = with maintainers; [ veehaitch ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 280e54a2b329..e8b4c7391599 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6008,6 +6008,8 @@ in {
 
   pyupdate = callPackage ../development/python-modules/pyupdate { };
 
+  pyupgrade = callPackage ../development/python-modules/pyupgrade { };
+
   pyusb = callPackage ../development/python-modules/pyusb { libusb1 = pkgs.libusb1; };
 
   pyutil = callPackage ../development/python-modules/pyutil { };
