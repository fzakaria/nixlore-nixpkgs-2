From: "Jordan Isaacs" <mail@jdisaacs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] virustotal-api: init at 1.1.11
Date: Mon, 24 Apr 2023 19:49:56 +0000
Message-ID: <228005.patch.9ada5fb1f043@nixpkgs.nixlore.dev>
In-Reply-To: <228005@nixpkgs.nixlore.dev>
References: <228005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228005/commits/9ada5fb1f043f6864852e571c04afbac87f23e29
X-GitHub-Login: jordanisaacs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/virustotal-api/default.nix | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/virustotal-api/default.nix

diff --git a/pkgs/development/python-modules/virustotal-api/default.nix b/pkgs/development/python-modules/virustotal-api/default.nix
new file mode 100644
index 000000000000..c2963f61da04
--- /dev/null
+++ b/pkgs/development/python-modules/virustotal-api/default.nix
@@ -0,0 +1,27 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, requests
+}:
+
+buildPythonPackage rec {
+  pname = "virustotal-api";
+  version = "1.1.11";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-nx14OoSOkop4qhaDcmRcaJnLvWuIiVHh1jNeW4feHD0=";
+  };
+
+  propagatedBuildInputs = [ requests ];
+
+  # Tests are not in pypi
+  doCheck = false;
+
+  meta = {
+    homepage = "https://pypi.org/project/virustotal-api";
+    description = "Virus Total Public/Private/Intel API (deprecated)";
+    maintainer = with lib.maintainers; [ jordanisaacs ];
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 267ceb9b8586..da20569761be 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12133,6 +12133,8 @@ self: super: with self; {
 
   virtualenvwrapper = callPackage ../development/python-modules/virtualenvwrapper { };
 
+  virustotal-api = callPackage ../development/python-modules/virustotal-api { };
+
   visitor = callPackage ../development/python-modules/visitor { };
 
   vispy = callPackage ../development/python-modules/vispy { };
