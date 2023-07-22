From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pyp: init at 1.1.0
Date: Sat, 22 Jul 2023 18:28:38 +0000
Message-ID: <244877.patch.12cb5b3150cc@nixpkgs.nixlore.dev>
In-Reply-To: <244877@nixpkgs.nixlore.dev>
References: <244877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244877/commits/12cb5b3150cc62aa4163ba589fbb6a5bcb726430
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/pyp/default.nix | 49 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/tools/text/pyp/default.nix

diff --git a/pkgs/tools/text/pyp/default.nix b/pkgs/tools/text/pyp/default.nix
new file mode 100644
index 000000000000..b3889853f9f7
--- /dev/null
+++ b/pkgs/tools/text/pyp/default.nix
@@ -0,0 +1,49 @@
+{ lib
+, fetchFromGitHub
+, python3
+, bc
+, jq
+}:
+
+let
+  pname = "pyp";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "hauntsaninja";
+    repo = "pyp";
+    rev = "v${version}";
+    hash = "sha256-A1Ip41kxH17BakHEWEuymfa24eBEl5FIHAWL+iZFM4I=";
+  };
+in
+python3.pkgs.buildPythonApplication {
+  inherit pname version src;
+
+  format = "pyproject";
+
+  nativeBuildInputs = [
+    python3.pkgs.flit-core
+  ];
+
+  nativeCheckInputs = [
+    python3.pkgs.pytest
+    bc
+    jq
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    PATH=$out/bin:$PATH pytest
+
+    runHook postCheck
+  '';
+
+  meta = {
+    homepage = "https://github.com/hauntsaninja/pyp";
+    description = "Easily run Python at the shell";
+    changelog = "https://github.com/hauntsaninja/pyp/blob/${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 951b7b41e4df..b755a27878f4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24189,6 +24189,8 @@ with pkgs;
     buildPythonApplication click future six;
   };
 
+  pyp = callPackage ../tools/text/pyp { };
+
   pru = callPackage ../tools/text/pru { };
 
   prospector = callPackage ../development/tools/prospector { };
