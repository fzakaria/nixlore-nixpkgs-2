From: "Isaac Shaha" <isaac.shaha64@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] awscurl: init at unstable-2023-07-10
Date: Sat, 15 Jul 2023 20:17:45 +0000
Message-ID: <243718.patch.f02e363265f5@nixpkgs.nixlore.dev>
In-Reply-To: <243718@nixpkgs.nixlore.dev>
References: <243718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243718/commits/f02e363265f56e735a566bf548a1b0a03c730f5a
X-GitHub-Login: IsaacShaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/awscurl/default.nix | 72 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/tools/networking/awscurl/default.nix

diff --git a/pkgs/tools/networking/awscurl/default.nix b/pkgs/tools/networking/awscurl/default.nix
new file mode 100644
index 000000000000..d9b2ead673c5
--- /dev/null
+++ b/pkgs/tools/networking/awscurl/default.nix
@@ -0,0 +1,72 @@
+{ fetchFromGitHub
+, lib
+, makeWrapper
+, python3
+}: with python3.pkgs;
+let
+  awscurl = buildPythonApplication {
+    pname = "awscurl";
+    # The latest stable version of awscurl (0.29) requires urllib3[secure],
+    # which is deprecated and requires a package that is not in nixpkgs
+    # (urllib3-secure-extra). Stable can be added with awscurl 0.30 presumably.
+    version = "unstable-2023-07-10";
+    format = "setuptools";
+
+    src = fetchFromGitHub {
+      owner = "okigan";
+      repo = "awscurl";
+      rev = "e47119b384edb33ca734f8b930e8ffde33882f3e";
+      hash = "sha256-NVGPB29kgLYpJnAiSUYoC9M11G9J1shbe1ZXbywRyUU=";
+    };
+
+    doCheck = true;
+
+    checkInputs = [
+      mock
+      pytest
+    ];
+
+    # Remove tests that require access to the internet or home directory.
+    checkPhase = ''
+      python -m pytest -k 'not integration_test'
+    '';
+
+    buildInputs = [
+      cryptography
+      pyopenssl
+    ];
+
+    propagatedBuildInputs = [
+      botocore
+      configargparse
+      configparser
+      requests
+      urllib3
+    ];
+
+    meta = with lib; {
+      description = "curl-like tool with AWS Signature Version 4 request signing.";
+      homepage = "https://github.com/okigan/awscurl";
+      license = licenses.mit;
+      maintainers = [ maintainers.isaacshaha ];
+      # I believe this would work on all platforms, but I don't have the
+      # resources to verify.
+      platforms = [
+        "x86_64-linux"
+      ];
+    };
+  };
+in
+stdenv.mkDerivation {
+  inherit (awscurl) pname version meta;
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  # Wrap awscurl so that Python is not in path.
+  buildCommand = ''
+    makeWrapper ${awscurl}/bin/awscurl $out/bin/awscurl \
+      --set PYTHONHOME "${python3}"
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eed03af992c0..8aa543095f50 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1577,6 +1577,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
+  awscurl = callPackage ../tools/networking/awscurl { };
+
   balena-cli = callPackage ../tools/admin/balena-cli { };
 
   basez = callPackage ../tools/misc/basez { };
