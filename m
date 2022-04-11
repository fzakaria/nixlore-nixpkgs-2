From: "Dawid Gliwka" <dawid.gliwka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.quart: init at 0.18.0
Date: Mon, 11 Apr 2022 11:58:39 +0000
Message-ID: <168268.patch.cc54d4f45e78@nixpkgs.nixlore.dev>
In-Reply-To: <168268@nixpkgs.nixlore.dev>
References: <168268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168268/commits/cc54d4f45e78c6f0815baefdd4723bae47704680
X-GitHub-Login: dgliwka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/quart/default.nix          | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/quart/default.nix

diff --git a/pkgs/development/python-modules/quart/default.nix b/pkgs/development/python-modules/quart/default.nix
new file mode 100644
index 000000000000..934abbe53971
--- /dev/null
+++ b/pkgs/development/python-modules/quart/default.nix
@@ -0,0 +1,57 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, click
+, aiofiles
+, werkzeug
+, jinja2
+, hypercorn
+, itsdangerous
+, blinker
+, hypothesis
+, pytestCheckHook
+, pytest-asyncio
+, poetry-core
+}:
+
+buildPythonPackage rec {
+  pname = "quart";
+  version = "0.18.0";
+  disabled = pythonOlder "3.7";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "pallets";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-xpMvCOFoSpuit+KnLs3iWwneK++mLgjD7E6vTUUMwaU=";
+  };
+
+  prePatch = ''
+    substituteInPlace pyproject.toml \
+        --replace "--no-cov-on-fail" ""
+  '';
+
+  propagatedBuildInputs = [ click aiofiles jinja2 hypercorn ];
+
+  checkInputs = [
+    pytestCheckHook
+    poetry-core
+    blinker
+    werkzeug
+    hypothesis
+    itsdangerous
+    pytest-asyncio
+  ];
+
+  pythonImportsCheck = [ "quart" ];
+
+  meta = with lib; {
+    homepage = "https://quart.palletsprojects.com/en/latest/";
+    description =
+      "ASGI web microframework, built as an asyncio alternative to Flask";
+    license = licenses.mit;
+    maintainers = with maintainers; [ dgliwka ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b675f9355377..fa252c3ac7f1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8629,6 +8629,8 @@ in {
 
   quantum-gateway = callPackage ../development/python-modules/quantum-gateway { };
 
+  quart = callPackage ../development/python-modules/quart { };
+
   querystring_parser = callPackage ../development/python-modules/querystring-parser { };
 
   questionary = callPackage ../development/python-modules/questionary { };
