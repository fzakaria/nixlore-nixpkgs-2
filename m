From: "GenericNerdyUsername" <genericnerdyusername@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/20] python3Packages.riscv-isac: init at 0.16.1
Date: Sat, 28 Jan 2023 20:33:52 +0000
Message-ID: <213222.patch.4230e35164a8@nixpkgs.nixlore.dev>
In-Reply-To: <213222@nixpkgs.nixlore.dev>
References: <213222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213222/commits/4230e35164a8d17f6f3338d108bd4cd12cf7ecb0
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/riscv-isac/default.nix     | 33 +++++++++++++++++++
 .../riscv-isac/pyelftools-version.patch       | 12 +++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/riscv-isac/default.nix
 create mode 100644 pkgs/development/python-modules/riscv-isac/pyelftools-version.patch

diff --git a/pkgs/development/python-modules/riscv-isac/default.nix b/pkgs/development/python-modules/riscv-isac/default.nix
new file mode 100644
index 000000000000..8318c5a17cb4
--- /dev/null
+++ b/pkgs/development/python-modules/riscv-isac/default.nix
@@ -0,0 +1,33 @@
+{ buildPythonPackage
+, click
+, colorlog
+, gitpython
+, pyelftools
+, pytablewriter
+, pytest
+, pyyaml
+, ruamel-yaml
+
+, fetchFromGitHub
+, lib
+}:
+
+buildPythonPackage rec {
+  pname = "riscv-isac";
+  version = "0.16.1";
+  src = fetchFromGitHub {
+    owner = "riscv-software-src";
+    repo = pname;
+    rev = version;
+    hash = "sha256-Krjr9bvpoOeNfMbYj/QbJ+Y+AVLjwrzj8KKMUXCfnMA=";
+  };
+  patches = [ ./pyelftools-version.patch ];
+  propagatedBuildInputs = [ click colorlog gitpython pyelftools pytablewriter pytest pyyaml ruamel-yaml ];
+
+  meta = with lib; {
+    homepage = "https://github.com/riscv/riscv-isac";
+    description = "riscv-isac is an ISA coverage extraction tool";
+    maintainers = with maintainers; [ genericnerdyusername ];
+    license = licenses.bsd3;
+  };
+}
diff --git a/pkgs/development/python-modules/riscv-isac/pyelftools-version.patch b/pkgs/development/python-modules/riscv-isac/pyelftools-version.patch
new file mode 100644
index 000000000000..9f5bf2636469
--- /dev/null
+++ b/pkgs/development/python-modules/riscv-isac/pyelftools-version.patch
@@ -0,0 +1,12 @@
+diff --git a/riscv_isac/requirements.txt b/riscv_isac/requirements.txt
+--- a/riscv_isac/requirements.txt
++++ b/riscv_isac/requirements.txt
+@@ -2,7 +2,7 @@ click
+ gitpython
+ ruamel.yaml>=0.16.0
+ pyyaml
+-pyelftools==0.26
++pyelftools
+ colorlog
+ pytest
+ pytablewriter
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1c6ac243589b..f47ec5808a32 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9996,6 +9996,8 @@ self: super: with self; {
 
   ripser = callPackage ../development/python-modules/ripser { };
 
+  riscv-isac = callPackage ../development/python-modules/riscv-isac { };
+
   rising = callPackage ../development/python-modules/rising { };
 
   ritassist = callPackage ../development/python-modules/ritassist { };
