From: "JB Gosselin" <1536838+dennajort@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] missing pyobjc
Date: Sat, 17 Dec 2022 02:51:34 +0000
Message-ID: <206473.patch.0df8d69f06b3@nixpkgs.nixlore.dev>
In-Reply-To: <206473@nixpkgs.nixlore.dev>
References: <206473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206473/commits/0df8d69f06b305921c5a3610b6b0e691991916e3
X-GitHub-Login: jbgosselin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ctap-keyring-device/default.nix           |  36 +++++
 pkgs/tools/admin/gimme-aws-creds/default.nix  | 150 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 pkgs/top-level/python-packages.nix            |   2 +
 4 files changed, 190 insertions(+)
 create mode 100644 pkgs/development/python-modules/ctap-keyring-device/default.nix
 create mode 100644 pkgs/tools/admin/gimme-aws-creds/default.nix

diff --git a/pkgs/development/python-modules/ctap-keyring-device/default.nix b/pkgs/development/python-modules/ctap-keyring-device/default.nix
new file mode 100644
index 000000000000..459592c30296
--- /dev/null
+++ b/pkgs/development/python-modules/ctap-keyring-device/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+# , six
+# , cryptography
+# , mock
+# , pyfakefs
+# , unittestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "ctap-keyring-device";
+  version = "1.0.6";
+  format = "wheel";
+
+  src = fetchPypi {
+    inherit version format;
+    pname = "ctap_keyring_device";
+    sha256 = "sha256-EsCKq9YDGL1CI+69EkY+l5uOv+w2xZQwWbLsoibtFCc=";
+  };
+
+  # propagatedBuildInputs = [ six cryptography ];
+
+  # checkInputs = [ unittestCheckHook mock pyfakefs ];
+
+  # unittestFlagsArray = [ "-v" ];
+
+  # pythonImportsCheck = [ "fido2" ];
+
+  meta = with lib; {
+    description = "CTAP (client-to-authenticator-protocol) device backed by python's keyring library";
+    homepage = "https://github.com/dany74q/ctap-keyring-device";
+    license = licenses.mit;
+    maintainers = with maintainers; [ prusnak ];
+  };
+}
diff --git a/pkgs/tools/admin/gimme-aws-creds/default.nix b/pkgs/tools/admin/gimme-aws-creds/default.nix
new file mode 100644
index 000000000000..25b96fa312cb
--- /dev/null
+++ b/pkgs/tools/admin/gimme-aws-creds/default.nix
@@ -0,0 +1,150 @@
+{ lib
+, python3
+# , groff
+# , less
+# , nix-update-script
+# , testers
+}:
+
+let
+  py = python3.override {
+    packageOverrides = self: super: {
+      fido2 = super.fido2.overridePythonAttrs (oldAttrs: rec {
+        version = "0.9.3";
+        src = self.fetchPypi {
+          inherit (oldAttrs) pname;
+          inherit version;
+          hash = "sha256-tF6JphCc/Lfxu1E3dqotZAjpXEgi+DolORi5RAg0Zuw=";
+        };
+      });
+
+      # awscrt = super.awscrt.overridePythonAttrs (oldAttrs: rec {
+      #   version = "0.14.0";
+      #   src = self.fetchPypi {
+      #     inherit (oldAttrs) pname;
+      #     inherit version;
+      #     hash = "sha256-MGLTFcsWVC/gTdgjny6LwyOO6QRc1QcLkVzy677Lqqw=";
+      #   };
+      # });
+
+      # prompt-toolkit = super.prompt-toolkit.overridePythonAttrs (oldAttrs: rec {
+      #   version = "3.0.28";
+      #   src = self.fetchPypi {
+      #     pname = "prompt_toolkit";
+      #     inherit version;
+      #     hash = "sha256-nxzRax6GwpaPJRnX+zHdnWaZFvUVYSwmnRTp7VK1FlA=";
+      #   };
+      # });
+    };
+  };
+
+  # py = python3;
+in
+with py.pkgs; buildPythonApplication rec {
+  pname = "gimme-aws-creds";
+  version = "2.4.4"; # N.B: if you change this, check if overrides are still up-to-date
+  format = "wheel";
+
+  src = fetchPypi {
+    inherit version format;
+    pname = "gimme_aws_creds";
+    hash = "sha256-twD/hb1kPBKegNLifdH1Kk6f8Cf0bsvP/tkQNTccSEg=";
+  };
+
+  nativeBuildInputs = [
+    # flit-core
+  ];
+
+  propagatedBuildInputs = [
+    boto3
+    python-dateutil
+    fido2
+    beautifulsoup4
+    # awscrt
+    # bcdoc
+    # colorama
+    # cryptography
+    # distro
+    # docutils
+    # groff
+    # less
+    # prompt-toolkit
+    # pyyaml
+    # rsa
+    # ruamel-yaml
+    # python-dateutil
+    # jmespath
+    # urllib3
+  ];
+
+  checkInputs = [
+    # jsonschema
+    # mock
+    # pytestCheckHook
+  ];
+
+  # postPatch = ''
+  #   substituteInPlace pyproject.toml \
+  #     --replace "colorama>=0.2.5,<0.4.4" "colorama" \
+  #     --replace "distro>=1.5.0,<1.6.0" "distro" \
+  #     --replace "cryptography>=3.3.2,<=38.0.1" "cryptography>=3.3.2,<=38.0.3"
+  # '';
+
+  # postInstall = ''
+  #   mkdir -p $out/${python3.sitePackages}/awscli/data
+  #   ${python3.interpreter} scripts/gen-ac-index --index-location $out/${python3.sitePackages}/awscli/data/ac.index
+
+  #   mkdir -p $out/share/bash-completion/completions
+  #   echo "complete -C $out/bin/aws_completer aws" > $out/share/bash-completion/completions/aws
+
+  #   mkdir -p $out/share/zsh/site-functions
+  #   mv $out/bin/aws_zsh_completer.sh $out/share/zsh/site-functions
+
+  #   rm $out/bin/aws.cmd
+  # '';
+
+  # doCheck = true;
+
+  # preCheck = ''
+  #   export PATH=$PATH:$out/bin
+  #   export HOME=$(mktemp -d)
+  # '';
+
+  # pytestFlagsArray = [
+  #   "-Wignore::DeprecationWarning"
+  # ];
+
+  # disabledTestPaths = [
+  #   # Integration tests require networking
+  #   "tests/integration"
+
+  #   # Disable slow tests (only run unit tests)
+  #   "tests/backends"
+  #   "tests/functional"
+  # ];
+
+  # pythonImportsCheck = [
+  #   "awscli"
+  # ];
+
+  # passthru = {
+  #   python = py; # for aws_shell
+  #   updateScript = nix-update-script {
+  #     attrPath = pname;
+  #   };
+  #   tests.version = testers.testVersion {
+  #     package = awscli2;
+  #     command = "aws --version";
+  #     version = version;
+  #   };
+  # };
+
+  meta = with lib; {
+    homepage = "https://github.com/Nike-Inc/gimme-aws-creds";
+    changelog = "https://github.com/Nike-Inc/gimme-aws-creds/releases";
+    description = "A CLI that utilizes Okta IdP via SAML to acquire temporary AWS credentials";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ bhipple davegallant bryanasdev000 devusb anthonyroussel ];
+    mainProgram = "gimme-aws-creds";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 887b29613371..fcaae1d2c710 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16354,6 +16354,8 @@ with pkgs;
 
   gImageReader = callPackage ../applications/misc/gImageReader { };
 
+  gimme-aws-creds = callPackage ../tools/admin/gimme-aws-creds { };
+
   guile_1_8 = callPackage ../development/interpreters/guile/1.8.nix { };
 
   # Needed for autogen
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0fbf573882a4..73cfe366f4e2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2091,6 +2091,8 @@ self: super: with self; {
 
   csvw = callPackage ../development/python-modules/csvw { };
 
+  ctap-keyring-device = callPackage ../development/python-modules/ctap-keyring-device { };
+
   cucumber-tag-expressions = callPackage ../development/python-modules/cucumber-tag-expressions { };
 
   cufflinks = callPackage ../development/python-modules/cufflinks { };
