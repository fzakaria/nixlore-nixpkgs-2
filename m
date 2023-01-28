From: "GenericNerdyUsername" <genericnerdyusername@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/20] python3Packages.simplesat: init at 0.8.2
Date: Sat, 28 Jan 2023 20:33:56 +0000
Message-ID: <213222.patch.002982fbc90e@nixpkgs.nixlore.dev>
In-Reply-To: <213222@nixpkgs.nixlore.dev>
References: <213222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213222/commits/002982fbc90e06ae37cf247b4e11bdfad458e0ac
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/simplesat/default.nix      | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/simplesat/default.nix

diff --git a/pkgs/development/python-modules/simplesat/default.nix b/pkgs/development/python-modules/simplesat/default.nix
new file mode 100644
index 000000000000..c5c995e59bbb
--- /dev/null
+++ b/pkgs/development/python-modules/simplesat/default.nix
@@ -0,0 +1,47 @@
+{ buildPythonPackage
+, fetchFromGitHub
+, writeText
+, lib
+
+, attrs
+, six
+, okonomiyaki
+}:
+
+let
+
+  versionFile = writeText "simplesat_ver" ''
+    # THIS FILE IS GENERATED FROM SETUP_EXT
+    version = '0.8.2'
+    full_version = '0.8.2'
+    git_revision = '4ce881644c872e629358e31f37bc8d099ce42591'
+    is_released = True
+
+    msi_version = '0.8.2.843'
+
+    version_info = (0, 8, 2, 'final', 0)
+  '';
+
+in buildPythonPackage rec {
+  pname = "simplesat";
+  version = "0.8.2";
+
+  propagatedBuildInputs = [ attrs six okonomiyaki ];
+
+  src = fetchFromGitHub {
+    owner = "enthought";
+    repo = "sat-solver";
+    rev = "v${version}";
+    hash = "sha256-6BQn1W2JGrMmNqgxi+sXx06XzNMcvwqYGMkpD0SSpT8=";
+  };
+
+  preConfigure = "cp ${versionFile} simplesat/_version.py";
+  setuptoolsCheckPhase = "true";
+
+  meta = with lib; {
+    homepage = "https://github.com/enthought/sat-solver";
+    description = "Prototype for SAT-based dependency handling";
+    maintainers = with maintainers; [ genericnerdyusername ];
+    license = licenses.bsd3;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 30cbf799b2a8..cb8059a3487c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10493,6 +10493,8 @@ self: super: with self; {
 
   simplenote = callPackage ../development/python-modules/simplenote { };
 
+  simplesat = callPackage ../development/python-modules/simplesat { };
+
   simple-di = callPackage ../development/python-modules/simple-di { };
 
   simple-rest-client = callPackage ../development/python-modules/simple-rest-client { };
