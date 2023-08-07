From: "Konrad Borowski" <konrad@borowski.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.setuptools-dso: init at 2.9
Date: Mon, 07 Aug 2023 16:10:49 +0000
Message-ID: <247762.patch.9dbc52dc5ee8@nixpkgs.nixlore.dev>
In-Reply-To: <247762@nixpkgs.nixlore.dev>
References: <247762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247762/commits/9dbc52dc5ee8de2ee3c0427f395da4752df0a3e7
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/setuptools-dso/default.nix | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/setuptools-dso/default.nix

diff --git a/pkgs/development/python-modules/setuptools-dso/default.nix b/pkgs/development/python-modules/setuptools-dso/default.nix
new file mode 100644
index 000000000000..f33bf113e7e1
--- /dev/null
+++ b/pkgs/development/python-modules/setuptools-dso/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, nose2
+, setuptools
+}:
+
+buildPythonPackage rec {
+  pname = "setuptools-dso";
+  version = "2.9";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "mdavidsaver";
+    repo = "setuptools_dso";
+    rev = version;
+    hash = "sha256-/OyPoe75EX2EqUjnVeACaq4NbY8G3tpG+IGP9KbBmIk=";
+  };
+
+  propagatedBuildInputs = [ setuptools ];
+
+  nativeCheckInputs = [ nose2 ];
+
+  checkPhase = ''
+    runHook preCheck
+    nose2 -v
+    runHook postCheck
+  '';
+
+  meta = with lib; {
+    description = "setuptools extension for building non-Python Dynamic Shared Objects";
+    homepage = "https://github.com/mdavidsaver/setuptools_dso";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ xfix ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 78c6a373b8fe..64d7d3c6f250 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11487,6 +11487,8 @@ self: super: with self; {
 
   setuptools-declarative-requirements = callPackage ../development/python-modules/setuptools-declarative-requirements { };
 
+  setuptools-dso = callPackage ../development/python-modules/setuptools-dso { };
+
   setuptools-gettext = callPackage ../development/python-modules/setuptools-gettext { };
 
   setuptools-git = callPackage ../development/python-modules/setuptools-git { };
