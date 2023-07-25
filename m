From: "Samuel W. Flint" <swflint@flintfam.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.busylight: init at 0.26.0
Date: Tue, 25 Jul 2023 16:18:27 +0000
Message-ID: <245412.patch.058721960fd0@nixpkgs.nixlore.dev>
In-Reply-To: <245412@nixpkgs.nixlore.dev>
References: <245412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245412/commits/058721960fd0c50593a383595a04f17f8c9b8491
X-GitHub-Login: swflint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/busylight/default.nix      | 92 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 94 insertions(+)
 create mode 100644 pkgs/development/python-modules/busylight/default.nix

diff --git a/pkgs/development/python-modules/busylight/default.nix b/pkgs/development/python-modules/busylight/default.nix
new file mode 100644
index 000000000000..5a7cf76cddf3
--- /dev/null
+++ b/pkgs/development/python-modules/busylight/default.nix
@@ -0,0 +1,92 @@
+{ lib
+, stdenv
+, buildPythonPackage
+, fetchFromGitHub
+, poetry-core
+, bitvector-for-humans
+, webcolors
+, pyserial
+, loguru
+, typer
+, fastapi
+, hidapi
+, setuptools
+, anyio
+, trio
+, uvicorn
+, pytestCheckHook
+, requests
+, httpx
+, pytest-mock
+}:
+
+buildPythonPackage rec {
+  pname = "busylight";
+  version = "0.26.0";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "JnyJny";
+    repo = "busylight";
+    rev = "refs/tags/${version}";
+    hash = "sha256-nNfDieUdWN+eVAh8+99POsvYawnX3pAOazLIue0p9ao=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+    --replace "poetry.masonry" "poetry.core.masonry" \
+    --replace 'loguru = "^0.6.0"' 'loguru = ">=0.6,<0.8"' \
+    --replace 'hidapi = "^0.13.1"' 'hidapi = "^0.14.0"' \
+    --replace 'typer = "^0.7.0"' 'typer = "^0.9.0"'
+  '';
+
+  nativeBuildInputs = [
+    poetry-core
+  ];
+
+  buildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    bitvector-for-humans
+    webcolors
+    pyserial
+    loguru
+    typer
+    fastapi
+    hidapi
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    requests
+    httpx
+    pytest-mock
+  ];
+
+  postInstall = ''
+    mkdir -p $out/etc/udev/rules.d/
+    $out/bin/busylight udev-rules -o $out/etc/udev/rules.d/99-busylights.rules
+  '';
+
+  pythonImportsCheck = [ "busylight" ];
+
+  passthru.optional-dependencies = {
+    webapi = [
+      uvicorn
+    ];
+    development = [
+      anyio
+      trio
+    ];
+  };
+
+  meta = {
+    homepage = "https://github.com/JnyJny/busylight";
+    description = "Control USB connected presence lights from multiple vendors via the command-line or web API";
+    changelog = "https://github.com/JnyJny/busylight/releases/tag/${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ swflint ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fd6e42b60a9e..6a29f8700cff 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1613,6 +1613,8 @@ self: super: with self; {
 
   bundlewrap = callPackage ../development/python-modules/bundlewrap { };
 
+  busylight = callPackage ../development/python-modules/busylight { };
+
   bx-py-utils = callPackage ../development/python-modules/bx-py-utils { };
 
   bx-python = callPackage ../development/python-modules/bx-python { };
