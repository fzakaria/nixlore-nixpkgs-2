From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] semgrep: init at 0.92.0
Date: Fri, 13 May 2022 04:56:55 +0000
Message-ID: <172808.patch.1b7b0c44bf67@nixpkgs.nixlore.dev>
In-Reply-To: <172808@nixpkgs.nixlore.dev>
References: <172808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172808/commits/1b7b0c44bf670a0625efa885f8c9f34d9b8151f4
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/semgrep/default.nix        | 76 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 80 insertions(+)
 create mode 100644 pkgs/development/python-modules/semgrep/default.nix

diff --git a/pkgs/development/python-modules/semgrep/default.nix b/pkgs/development/python-modules/semgrep/default.nix
new file mode 100644
index 000000000000..9c0c2e005080
--- /dev/null
+++ b/pkgs/development/python-modules/semgrep/default.nix
@@ -0,0 +1,76 @@
+{ lib, buildPythonPackage, fetchPypi, fetchurl, fetchzip, jsonschema
+, wcmatch, click, ruamel-yaml, click-option-group, boltons, tqdm, glom, requests
+, colorama, defusedxml, packaging, peewee, setuptools }:
+
+let
+  version = "0.92.0";
+
+  # semgrep engine is written in OCaml and sources are present in
+  # https://github.com/returntocorp/semgrep, but I failed to build it.
+  #
+  # It looks like dypgen required ocaml <= 4.06 and atdgen ocaml >= 4.08.
+  #
+  # Clearly, I don't understand something, and this can and should be done
+  # properly. In mean time, I cheat and download upstream-provided static
+  # binary. That constraints derivation to x86_64 architecture.
+  #
+  # 2022-05-12 ~kaction
+  semgrep-core = fetchzip {
+    url = "https://github.com/returntocorp/semgrep/releases/download/v${version}/semgrep-v${version}-ubuntu-16.04.tgz";
+    sha256 = "01zn4xihzgwvyadfqzk8r1ngihsx6m4m1wrfyzady8h1x11v877a";
+    stripRoot = false;
+    extraPostFetch = ''
+      mv $out/semgrep-files $out/bin
+    '';
+  };
+
+in buildPythonPackage rec {
+  pname = "semgrep";
+  inherit version;
+
+  # FIXME: This is also cheating, should fetch from github.
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1nsfk7dkfl6ddqvrsrc1afhjlpj7mfcii5svljh286v6i0nf25sx";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py                \
+      --replace 'jsonschema~=' 'jsonschema>=' \
+      --replace 'boltons~=' 'boltons<='
+  '';
+
+  # Upstream insists that `semgrep-core` is present in build environment, hence
+  # it must be in nativeBuildInputs. But really it is propagated runtime
+  # dependency.
+  nativeBuildInputs = [ semgrep-core ];
+
+  propagatedBuildInputs = [
+    semgrep-core
+
+    boltons
+    click
+    click-option-group
+    colorama
+    defusedxml
+    glom
+    jsonschema
+    packaging
+    peewee
+    requests
+    ruamel-yaml
+    setuptools
+    tqdm
+    wcmatch
+  ];
+
+  pythonImportsCheck = [ "semgrep" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/returntocorp/semgrep";
+    description = "Lightweight static analysis for many languages.";
+    license = licenses.lgpl2;
+    maintainers = with maintainers; [ kaction ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f4d3a4be3f68..4c3ffcd81781 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16106,6 +16106,8 @@ with pkgs;
 
   selendroid = callPackage ../development/tools/selenium/selendroid { };
 
+  semgrep = with python3Packages; toPythonApplication semgrep;
+
   semver-tool = callPackage ../development/tools/misc/semver-tool { };
 
   semantik = libsForQt5.callPackage ../applications/office/semantik { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 211038703954..41253df524dd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9368,6 +9368,8 @@ in {
 
   semantic-version = callPackage ../development/python-modules/semantic-version { };
 
+  semgrep = callPackage ../development/python-modules/semgrep { };
+
   semver = callPackage ../development/python-modules/semver { };
 
   send2trash = callPackage ../development/python-modules/send2trash { };
