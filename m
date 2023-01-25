From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-sim: init at 0.2.7
Date: Wed, 25 Jan 2023 23:09:10 +0000
Message-ID: <212680.patch.1a5d05dcc026@nixpkgs.nixlore.dev>
In-Reply-To: <212680@nixpkgs.nixlore.dev>
References: <212680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212680/commits/1a5d05dcc026733bfb77256c01693d8aad43e974
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-sim/default.nix    | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/applications/version-management/git-sim/default.nix

diff --git a/pkgs/applications/version-management/git-sim/default.nix b/pkgs/applications/version-management/git-sim/default.nix
new file mode 100644
index 000000000000..7268232cc1fb
--- /dev/null
+++ b/pkgs/applications/version-management/git-sim/default.nix
@@ -0,0 +1,48 @@
+{ lib
+, fetchFromGitHub
+, python3
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "git-sim";
+  version = "0.2.7";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "initialcommit-com";
+    repo = "git-sim";
+    rev = "v${version}";
+    sha256 = "sha256-Ik+KVC1JnOWYODtlIMHG0e7JP3PKB02UrhQEPGYlabo=";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace '"opencv-python-headless",' "" \
+      --replace '"git-dummy",' "" \
+      --replace '"git-dummy=git_dummy.__main__:app",' ""
+  '';
+
+  propagatedBuildInputs = with python3.pkgs; [
+    gitpython
+    manim
+    opencv4
+    typer
+    pydantic
+  ];
+
+  # ModuleNotFoundError: No module named 'git_sim.git_sim'
+  # also requires extra package git-dummy and had in previous version problems when run without xserver
+  doCheck = false;
+
+  checkPhase = ''
+    python test.py
+  '';
+
+  meta = with lib; {
+    description = "Visually simulate Git operations in your own repos with a single terminal command";
+    homepage = "https://initialcommit.com/tools/git-sim";
+    downloagPage = "https://github.com/initialcommit-com/git-sim";
+    license = licenses.mit;
+    maintainers = with maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9f5b420eedd4..4e08dbc327ee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1943,6 +1943,8 @@ with pkgs;
     openssl = openssl_1_1;
   };
 
+  git-sim = callPackage ../applications/version-management/git-sim { };
+
   git-sizer = callPackage ../applications/version-management/git-sizer { };
 
   git-stack = callPackage ../applications/version-management/git-stack {
