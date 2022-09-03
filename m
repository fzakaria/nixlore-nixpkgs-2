From: "Azat Bahawi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.ansible-later: 2.0.16 -> 2.0.19
Date: Sat, 03 Sep 2022 10:52:01 +0000
Message-ID: <189581.patch.d825c318999b@nixpkgs.nixlore.dev>
In-Reply-To: <189581@nixpkgs.nixlore.dev>
References: <189581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189581/commits/d825c318999bf8cd7914b93bede116f1528e9eb5
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ansible-later/default.nix  | 27 +++++++++++--------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/ansible-later/default.nix b/pkgs/development/python-modules/ansible-later/default.nix
index 9e0af254b3f9..ce53a2d85661 100644
--- a/pkgs/development/python-modules/ansible-later/default.nix
+++ b/pkgs/development/python-modules/ansible-later/default.nix
@@ -23,7 +23,7 @@
 
 buildPythonPackage rec {
   pname = "ansible-later";
-  version = "2.0.16";
+  version = "2.0.19";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
@@ -31,20 +31,15 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "thegeeklab";
     repo = pname;
-    rev = "refs/tags/v${version}";
-    hash = "sha256-AlLy8rqqNrJtoI01OHq8W1Oi8iN8RiBdtq2sZ7zlTyM=";
+    rev = "v${version}";
+    hash = "sha256-kyoNuykPWdH8uHxjl0nWVwyFYLeWjbtOTkEZ1fG7x5E=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace 'version = "0.0.0"' 'version = "${version}"' \
-      --replace " --cov=ansiblelater --cov-report=xml:coverage.xml --cov-report=term --cov-append --no-cov-on-fail" "" \
-      --replace 'PyYAML = "6.0"' 'PyYAML = "*"' \
-      --replace 'unidiff = "0.7.3"' 'unidiff = "*"' \
       --replace 'jsonschema = "' 'jsonschema = "^' \
-      --replace 'python-json-logger = "' 'python-json-logger = "^' \
-      --replace 'toolz = "0.11.2' 'toolz = "*' \
-      --replace 'yamllint = "' 'yamllint = "^'
+      --replace "--cov=ansiblelater --cov-report=xml:coverage.xml --cov-report=term --cov-append --no-cov-on-fail" "" \
   '';
 
   nativeBuildInputs = [
@@ -82,9 +77,19 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
-    description = "Best practice scanner for Ansible roles and playbooks";
+    description = "Another best practice scanner for Ansible roles and playbooks";
+    longDescription = ''
+      ansible-later is a best practice scanner and linting tool. In most cases,
+      if you write Ansible roles in a team, it helps to have a coding or best
+      practice guideline in place. This will make Ansible roles more readable
+      for all maintainers and can reduce the troubleshooting time. While
+      ansible-later aims to be a fast and easy to use linting tool for your
+      Ansible resources, it might not be that feature completed as required in
+      some situations. If you need a more in-depth analysis you can take a look
+      at ansible-lint.
+    '';
     homepage = "https://github.com/thegeeklab/ansible-later";
     license = licenses.mit;
-    maintainers = with maintainers; [ tboerger ];
+    maintainers = with maintainers; [ azahi tboerger ];
   };
 }
