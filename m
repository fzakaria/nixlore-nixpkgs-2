From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pyrate-limiter: init at 2.10.0
Date: Sun, 12 Feb 2023 19:33:27 +0000
Message-ID: <216045.patch.d1c01ddce4d9@nixpkgs.nixlore.dev>
In-Reply-To: <216045@nixpkgs.nixlore.dev>
References: <216045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216045/commits/d1c01ddce4d91bebffd8c6aebdac69605d7cfe63
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyrate-limiter/default.nix | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyrate-limiter/default.nix

diff --git a/pkgs/development/python-modules/pyrate-limiter/default.nix b/pkgs/development/python-modules/pyrate-limiter/default.nix
new file mode 100644
index 000000000000..3aa0d42e2d50
--- /dev/null
+++ b/pkgs/development/python-modules/pyrate-limiter/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, poetry-core
+}:
+
+buildPythonPackage rec {
+  pname = "pyrate-limiter";
+  version = "2.10.0";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "vutran1710";
+    repo = "PyrateLimiter";
+    rev = "v${version}";
+    hash = "sha256-CPusPeyTS+QyWiMHsU0ii9ZxPuizsqv0wQy3uicrDw0=";
+  };
+
+  nativeBuildInputs = [
+    poetry-core
+  ];
+
+  pythonImportsCheck = [
+    "pyrate_limiter"
+  ];
+
+  meta = with lib; {
+    description = "Python Rate-Limiter using Leaky-Bucket Algorimth Family";
+    homepage = "https://github.com/vutran1710/PyrateLimiter";
+    changelog = "https://github.com/vutran1710/PyrateLimiter/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ kranzes ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 903001e5e757..20dbd181ecaf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9105,6 +9105,8 @@ self: super: with self; {
 
   pyramid_multiauth = callPackage ../development/python-modules/pyramid_multiauth { };
 
+  pyrate-limiter = callPackage ../development/python-modules/pyrate-limiter { };
+
   pyreadstat = callPackage ../development/python-modules/pyreadstat {
     inherit (pkgs.darwin) libiconv;
   };
