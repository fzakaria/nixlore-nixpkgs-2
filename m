From: "David Arnold" <david.arnold@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frappe-bench: init at 5.16.1
Date: Sun, 05 Feb 2023 19:15:56 +0000
Message-ID: <214800.patch.7ee7226e5505@nixpkgs.nixlore.dev>
In-Reply-To: <214800@nixpkgs.nixlore.dev>
References: <214800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214800/commits/7ee7226e5505ac9efcbdef4201856a1d10496ec1
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/frappe-bench/default.nix | 79 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 +
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/misc/frappe-bench/default.nix

diff --git a/pkgs/misc/frappe-bench/default.nix b/pkgs/misc/frappe-bench/default.nix
new file mode 100644
index 000000000000..7e60e5bc91c9
--- /dev/null
+++ b/pkgs/misc/frappe-bench/default.nix
@@ -0,0 +1,79 @@
+{ lib
+, python3
+, fetchFromGitHub
+, honcho
+, staticjinja
+, redis
+, nodejs
+, mariadb
+, postgresql
+, yarn
+, cron
+, nginx
+, gitMinimal
+, coreutils
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "bench";
+  version = "5.16.1";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "frappe";
+    repo = "bench";
+    rev = "v${version}";
+    hash = "sha256-r9H9IO+MvDu5Dgidqz8mHXjoDt5cU6Tw9UzMclHpSPI=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace 'Jinja2~=3.0.3' 'Jinja2' \
+      --replace 'python-crontab~=2.6.0' 'python-crontab' \
+      --replace 'semantic-version~=2.8.2' 'semantic-version'
+  '';
+
+  propagatedBuildInputs = [
+    coreutils
+    gitMinimal
+    # non-python runtime deps
+    redis
+    nodejs
+    mariadb
+    postgresql
+    yarn
+    cron
+    # wkhtmltopdf - has unmaintained dep; pdf printing not available out of the box
+    # https://github.com/frappe/bench/issues/1427
+    nginx
+  ] ++ (with python3.pkgs; [
+    # for bench's own environment management
+    pip
+    supervisor
+    psutil
+    # other
+    click
+    gitpython
+    python-crontab
+    requests
+    semantic-version
+    setuptools
+    tomli
+    # python; but not in pythonPackages
+    honcho
+    staticjinja
+  ]);
+
+  nativeBuildInputs = with python3.pkgs; [
+    hatchling
+  ];
+
+  pythonImportsCheck = [ "bench" ];
+
+  meta = with lib; {
+    description = "CLI to manage Multi-tenant deployments for Frappe apps";
+    homepage = "https://github.com/frappe/bench";
+    license = with licenses; [ gpl3 ];
+    maintainers = with maintainers; [ blaggacao ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c6bd0e392d23..0e6afa79704e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19616,6 +19616,8 @@ with pkgs;
   fplll = callPackage ../development/libraries/fplll {};
   fplll_20160331 = callPackage ../development/libraries/fplll/20160331.nix {};
 
+  frappe-bench = callPackage ../misc/frappe-bench { };
+
   freeimage = callPackage ../development/libraries/freeimage {
     inherit (darwin) autoSignDarwinBinariesHook;
     libraw = libraw_unstable;
