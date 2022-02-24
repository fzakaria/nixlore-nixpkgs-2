From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] python3Packages.msk: init at 0.3.16
Date: Thu, 24 Feb 2022 00:29:28 +0000
Message-ID: <161596.patch.8c7555b8b644@nixpkgs.nixlore.dev>
In-Reply-To: <161596@nixpkgs.nixlore.dev>
References: <161596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161596/commits/8c7555b8b644850fb235c3d49c00ed2e227d4ee9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/msk/default.nix            | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/msk/default.nix

diff --git a/pkgs/development/python-modules/msk/default.nix b/pkgs/development/python-modules/msk/default.nix
new file mode 100644
index 000000000000..958ee3df10b7
--- /dev/null
+++ b/pkgs/development/python-modules/msk/default.nix
@@ -0,0 +1,54 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+
+# runtime
+, GitPython
+, PyGithub
+, colorama
+, msm
+, requests
+}:
+
+let
+  pname = "msm";
+  version = "0.3.16";
+in
+buildPythonPackage {
+  inherit pname version;
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "MycroftAI";
+    repo = "mycroft-skills-kit";
+    rev = "v${version}";
+    hash = "sha256-yeiDpqaTzFFWXHMyvE8zHWKYoqSEtuU85De9m94+obo=";
+  };
+
+  propagatedBuildInputs = [
+    GitPython
+    PyGithub
+    colorama
+    msm
+    requests
+  ];
+
+  # no tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "msk"
+  ];
+
+
+  meta = with lib; {
+    description = "Mycroft Skills Kit";
+    longDescription = ''
+      A tool to help with creating, uploading, and upgrading Mycroft
+      skills on the skills repo.
+    '';
+    homepage = "https://github.com/MycroftAI/mycroft-skills-kit";
+    license = licenses.asl20;
+    maintainers = teams.mycroft.members;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 09baf8157f10..b326d1ba78e5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5350,6 +5350,8 @@ in {
 
   msgpack-numpy = callPackage ../development/python-modules/msgpack-numpy { };
 
+  msk = callPackage ../development/python-modules/msk { };
+
   msldap = callPackage ../development/python-modules/msldap { };
 
   msm = callPackage ../development/python-modules/msm { };
