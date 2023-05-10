From: "nviets" <nathan.g.viets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.rsconnect-python: init at 1.16.0
Date: Wed, 10 May 2023 23:38:59 +0000
Message-ID: <231189.patch.ec8b658e68c2@nixpkgs.nixlore.dev>
In-Reply-To: <231189@nixpkgs.nixlore.dev>
References: <231189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231189/commits/ec8b658e68c291bf1698eefb6d84b0b39b1e832c
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rsconnect-python/default.nix              | 88 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 90 insertions(+)
 create mode 100644 pkgs/development/python-modules/rsconnect-python/default.nix

diff --git a/pkgs/development/python-modules/rsconnect-python/default.nix b/pkgs/development/python-modules/rsconnect-python/default.nix
new file mode 100644
index 000000000000..fcd165d9c854
--- /dev/null
+++ b/pkgs/development/python-modules/rsconnect-python/default.nix
@@ -0,0 +1,88 @@
+{ lib
+, stdenv
+, buildPythonPackage
+, pythonOlder
+, fetchFromGitHub
+
+# setup requirements
+, setuptools
+, setuptools_scm
+, toml
+, wheel
+
+# install requirements
+, six
+, click
+, pip
+, semver
+, pyjwt
+
+# check requirements
+, pytest
+, httpretty
+, nbconvert
+, ipykernel
+}:
+
+buildPythonPackage rec {
+  pname = "rsconnect-python";
+  version = "1.16.0";
+  format = "pyproject";
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "rstudio";
+    repo = "rsconnect-python";
+    rev = "${version}";
+    hash = "sha256-DWfr2baGfAp6CdDS/cCinG12XBGoViwEFkxW8zPT86Q=";
+  };
+
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  postPatch = ''
+    substituteInPlace setup.py --replace 'semver>=2.0.0,<3.0.0' 'semver>=2.0.0'
+  '';
+
+  nativeBuildInputs = [
+    setuptools
+    setuptools_scm
+    toml
+    wheel
+  ];
+
+  propagatedBuildInputs = [
+    six
+    click
+    pip
+    semver
+    pyjwt
+  ];
+
+  nativeCheckInputs = [
+    pytest
+    httpretty
+    nbconvert
+    ipykernel
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    # Needed to avoid /homeless-shelter error
+    export HOME=$(mktemp -d)
+    pytest tests/
+    runHook postCheck
+  '';
+
+  doCheck = true;
+
+  pythonImportsCheck = [ "rsconnect" ];
+
+  meta = with lib; {
+    homepage = "https://docs.posit.co/rsconnect-python";
+    description = "The rsconnect-python CLI";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ nviets ];
+    platforms = platforms.unix;
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 24bf24a2dbd6..187ad5cb718c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10827,6 +10827,8 @@ self: super: with self; {
 
   rsa = callPackage ../development/python-modules/rsa { };
 
+  rsconnect-python = callPackage ../development/python-modules/rsconnect-python { };
+
   rsskey = callPackage ../development/python-modules/rsskey { };
 
   rst2ansi = callPackage ../development/python-modules/rst2ansi { };
