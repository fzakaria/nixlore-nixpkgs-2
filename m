From: "techknowlogick" <techknowlogick@gitea.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wtfis: init at 0.2.2
Date: Wed, 17 Aug 2022 01:14:42 +0000
Message-ID: <187048.patch.85b52d1cc800@nixpkgs.nixlore.dev>
In-Reply-To: <187048@nixpkgs.nixlore.dev>
References: <187048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187048/commits/85b52d1cc80015d2a171d210cfa2ad7981019563
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wtfis/default.nix          | 49 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/wtfis/default.nix

diff --git a/pkgs/development/python-modules/wtfis/default.nix b/pkgs/development/python-modules/wtfis/default.nix
new file mode 100644
index 000000000000..6e5e41aeb431
--- /dev/null
+++ b/pkgs/development/python-modules/wtfis/default.nix
@@ -0,0 +1,49 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, hatchling
+, pydantic
+, requests
+, rich
+, rich-rst
+, pytest-mock
+, pytestCheckHook
+, shodan
+}:
+
+buildPythonPackage rec {
+  pname = "wtfis";
+  version = "0.2.2";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "pirxthepilot";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-LgN0t+6peT1x8/wC+gzlhj4tyFAe753aC0xAICvi7yg=";
+  };
+
+  propagatedBuildInputs = [
+    hatchling
+    pydantic
+    requests
+    rich
+    shodan
+  ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace '"rich~=12.5.1",' ""
+  '';
+
+
+  meta = with lib; {
+    description = "Passive host and domain name lookup tool for non-robots";
+    homepage = "https://github.com/pirxthepilot/wtfis";
+    license = licenses.mit;
+    maintainers = with maintainers; [ techknowlogick ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bd7a49ef54fe..b1c9e1deaa1b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36172,6 +36172,8 @@ with pkgs;
 
   wtf = callPackage ../applications/misc/wtf { };
 
+  wtfis = with python3Packages; toPythonApplication wtfis;
+
   zk-shell = callPackage ../applications/misc/zk-shell { };
 
   tora = libsForQt5.callPackage ../development/tools/tora {};
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9c5aacd7bfb2..68367008f829 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11574,6 +11574,8 @@ in {
 
   wsproto = callPackage ../development/python-modules/wsproto { };
 
+  wtfis = callPackage ../development/python-modules/wtfis { };
+
   wtforms = callPackage ../development/python-modules/wtforms { };
 
   wtf-peewee = callPackage ../development/python-modules/wtf-peewee { };
