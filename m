From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oelint-adv: init at 3.21.4
Date: Sun, 07 May 2023 19:19:37 +0000
Message-ID: <230566.patch.911d3eacc6dc@nixpkgs.nixlore.dev>
In-Reply-To: <230566@nixpkgs.nixlore.dev>
References: <230566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230566/commits/911d3eacc6dcbd15cda4a19cb8d122ecd457509a
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two tests have to be disabled as they require network access, and the
coverage has to be lowered as required to pass.

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 pkgs/development/tools/oelint-adv/default.nix | 55 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/tools/oelint-adv/default.nix

diff --git a/pkgs/development/tools/oelint-adv/default.nix b/pkgs/development/tools/oelint-adv/default.nix
new file mode 100644
index 000000000000..cdf5da97fd5c
--- /dev/null
+++ b/pkgs/development/tools/oelint-adv/default.nix
@@ -0,0 +1,55 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, pythonRelaxDepsHook
+, anytree
+, colorama
+, oelint-parser
+, urllib3
+, pytestCheckHook
+, pytest-cov
+, pytest-forked
+, pytest-random-order
+, pytest-socket
+, pytest-sugar
+}:
+
+buildPythonPackage rec {
+  pname = "oelint-adv";
+  version = "3.21.4";
+
+  src = fetchFromGitHub {
+    owner = "priv-kweihmann";
+    repo = pname;
+    rev = version;
+    hash = "sha256-OAvL0VZXAXYp4RvNzPtMHMU5AkQLj6tu/My270BaMTM=";
+  };
+
+  disabled = pythonOlder "3.7";
+
+  nativeBuildInputs = [ pythonRelaxDepsHook ];
+  pythonRelaxDeps = true;
+
+  propagatedBuildInputs = [ anytree colorama oelint-parser urllib3 ];
+
+  checkInputs = [
+    pytest-cov
+    pytest-forked
+    pytest-random-order
+    pytest-socket
+    pytest-sugar
+    pytestCheckHook
+  ];
+
+  pytestFlagsArray = [ "--cov-fail-under=30" ];
+  disabledTests = [ "oelint.vars.homepageping" ];
+
+  meta = with lib; {
+    description = "Advanced linter for BitBake recipes based on oelint";
+    homepage = "https://github.com/priv-kweihmann/oelint-adv";
+    changelog = "https://github.com/priv-kweihmann/oelint-adv/releases/tag/${version}";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ christoph-heiss ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d181a853143d..86f1959b1ffd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19120,6 +19120,8 @@ with pkgs;
 
   omake = callPackage ../development/tools/ocaml/omake { };
 
+  oelint-adv = with python3Packages; callPackage ../development/tools/oelint-adv { };
+
   omniorb = callPackage ../development/tools/omniorb { };
 
   openai = with python3Packages; toPythonApplication openai;
