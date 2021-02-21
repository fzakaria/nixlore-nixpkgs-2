From: "Graham Bennett" <graham@grahambennett.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.authcaptureproxy: init at 0.4.2
Date: Sun, 21 Feb 2021 01:00:24 +0000
Message-ID: <113855.patch.47a260ce890b@nixpkgs.nixlore.dev>
In-Reply-To: <113855@nixpkgs.nixlore.dev>
References: <113855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113855/commits/47a260ce890b96f52255b23604e99e005c71fd21
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../authcaptureproxy/default.nix              | 66 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/development/python-modules/authcaptureproxy/default.nix

diff --git a/pkgs/development/python-modules/authcaptureproxy/default.nix b/pkgs/development/python-modules/authcaptureproxy/default.nix
new file mode 100644
index 000000000000..ed6f69df4af5
--- /dev/null
+++ b/pkgs/development/python-modules/authcaptureproxy/default.nix
@@ -0,0 +1,66 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, isPy3k
+, aiohttp
+, beautifulsoup4
+, importlib-metadata
+, multidict
+, poetry
+, pytest-asyncio
+, pytestCheckHook
+, pythonAtLeast
+, pythonOlder
+, typer
+, yarl
+}:
+
+buildPythonPackage rec {
+  pname = "authcaptureproxy";
+  version = "0.4.2";
+  format = "pyproject";
+
+  # Fetch from Github because PyPI distribution does not include tests
+  src = fetchFromGitHub {
+    owner = "alandtse";
+    repo = "auth_capture_proxy";
+    rev = "v${version}";
+    sha256 = "1r22k5h35nrqcg128z2jyfa7shkf873d3l813fzfv7869c9msbs9";
+  };
+
+  disabled = !isPy3k;
+
+  # Lower importlib-metadata requirement and remove entirely Python >= 3.8 since
+  # it's built-in (and the code will use the built-in version)
+  #
+  # TODO: update once we have importlib-metadata >= 3.4.0 in nixpkgs
+  patchPhase = if pythonAtLeast "3.8" then ''
+    sed -i '/importlib-metadata/d' pyproject.toml
+  '' else ''
+    sed -i 's/importlib-metadata = "^3.4.0"/importlib-metadata = "^1.7.0"/' pyproject.toml
+  '';
+
+  nativeBuildInputs = [
+    poetry
+  ];
+
+  propagatedBuildInputs = [
+    aiohttp
+    beautifulsoup4
+    multidict
+    typer
+    yarl
+  ] ++ lib.optionals (pythonOlder "3.8") [ importlib-metadata ];
+
+  checkInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/alandtse/auth_capture_proxy";
+    license = licenses.asl20;
+    description = "A Python project to create a proxy to capture authentication information from a webpage.";
+    maintainers = with maintainers; [ graham33 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d67b31e9c3d1..0f5e9c7f514b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -554,6 +554,8 @@ in {
 
   auth0-python = callPackage ../development/python-modules/auth0-python { };
 
+  authcaptureproxy = callPackage ../development/python-modules/authcaptureproxy { };
+
   authheaders = callPackage ../development/python-modules/authheaders { };
 
   authlib = callPackage ../development/python-modules/authlib { };
