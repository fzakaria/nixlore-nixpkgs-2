From: "jpts" <james@cleverley-prance.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] penelope: init at 0.9.2
Date: Wed, 28 Jun 2023 21:56:01 +0000
Message-ID: <240422.patch.e930da4b0b13@nixpkgs.nixlore.dev>
In-Reply-To: <240422@nixpkgs.nixlore.dev>
References: <240422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240422/commits/e930da4b0b13a8fd5d43473b6431fbfac843afec
X-GitHub-Login: jpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/penelope/default.nix       | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/penelope/default.nix

diff --git a/pkgs/development/python-modules/penelope/default.nix b/pkgs/development/python-modules/penelope/default.nix
new file mode 100644
index 000000000000..1b4e132322d7
--- /dev/null
+++ b/pkgs/development/python-modules/penelope/default.nix
@@ -0,0 +1,56 @@
+{ lib
+, stdenv
+, buildPythonPackage
+, fetchFromGitHub
+, fetchpatch
+, setuptools
+, python3
+}:
+buildPythonPackage rec {
+  name = "penelope";
+  owner = "brightio";
+  version = "0.9.2";
+  repo = name;
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    inherit owner repo;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-KlbB7i009UttTp+/MaF3y9CGUkAGEQQq/W+hQYKk9CY=";
+  };
+
+  patches = [
+    (fetchpatch {
+      url = "https://patch-diff.githubusercontent.com/raw/brightio/penelope/pull/17.patch";
+      sha256 = "sha256-nlhqQrmih7n4cDNqCqOJn3KJLnmKvd8HfUDk7+m8xLo=";
+    })
+  ];
+
+  nativeBuildInputs = with python3.pkgs; [
+    setuptools
+    wheel
+  ];
+
+  postPatch = ''
+    sed -i -e 's/^  version = .*/  version = "${version}"/g' pyproject.toml
+  '';
+
+  # We are a script, no tests
+  doCheck = false;
+
+  postInstall = ''
+    mv $out/bin/penelope.py $out/bin/penelope
+  '';
+
+  meta = {
+    homepage = "https://github.com/brightio/penelope";
+    changelog = "https://github.com/brightio/penelope/tag/v${version}";
+    description = "Reverse Shell Handler";
+    longDescription = ''
+      Penelope is a shell handler designed to be easy to use and intended to replace netcat when exploiting RCE vulnerabilities.
+    '';
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ jpts ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ba3285fb0fc1..2db420c33685 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8865,6 +8865,8 @@ self: super: with self; {
 
   pendulum = callPackage ../development/python-modules/pendulum { };
 
+  penelope = callPackage ../development/python-modules/penelope { };
+
   pep440 = callPackage ../development/python-modules/pep440 { };
 
   pep517 = callPackage ../development/python-modules/pep517 { };
