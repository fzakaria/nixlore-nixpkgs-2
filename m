From: "Tomas Drtina" <tdrtina-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.argparse-dataclass: init at 1.0.0
Date: Mon, 15 May 2023 19:25:25 +0000
Message-ID: <232080.patch.c491427c4364@nixpkgs.nixlore.dev>
In-Reply-To: <232080@nixpkgs.nixlore.dev>
References: <232080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232080/commits/c491427c43641bed9f4d810e8de615cd072b37e4
X-GitHub-Login: tm-drtina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../argparse-dataclass/default.nix            | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/argparse-dataclass/default.nix

diff --git a/pkgs/development/python-modules/argparse-dataclass/default.nix b/pkgs/development/python-modules/argparse-dataclass/default.nix
new file mode 100644
index 000000000000..993242e4bd80
--- /dev/null
+++ b/pkgs/development/python-modules/argparse-dataclass/default.nix
@@ -0,0 +1,24 @@
+{ lib, buildPythonPackage, fetchFromGitHub, pytestCheckHook }:
+
+buildPythonPackage rec {
+  pname = "argparse-dataclass";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "mivade";
+    repo = "argparse_dataclass";
+    rev = version;
+    sha256 = "6//XQKUnCH3ZtOL6M/EstMJ537nEmbuGQNqfelTluOs=";
+  };
+
+  checkInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "argparse_dataclass" ];
+
+  meta = with lib; {
+    description = "Declarative CLIs with argparse and dataclasses";
+    homepage = "https://github.com/mivade/argparse_dataclass";
+    license = licenses.mit;
+    maintainers = with maintainers; [ tm-drtina ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8d39f1c0558a..315ea897203d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -612,6 +612,8 @@ self: super: with self; {
 
   argparse-addons = callPackage ../development/python-modules/argparse-addons { };
 
+  argparse-dataclass = callPackage ../development/python-modules/argparse-dataclass { };
+
   args = callPackage ../development/python-modules/args { };
 
   aria2p = callPackage ../development/python-modules/aria2p { };
