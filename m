From: "Ivan Tkachev" <ivan.tkachev@annalect.omd.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.sqlalchemy-jsonfield: init at 1.0.0
Date: Tue, 29 Jun 2021 14:22:30 +0000
Message-ID: <128632.patch.f41d6886eea4@nixpkgs.nixlore.dev>
In-Reply-To: <128632@nixpkgs.nixlore.dev>
References: <128632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128632/commits/f41d6886eea46612fa905e603f14817bc1a8c784
X-GitHub-Login: ivan-tkatchev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sqlalchemy-jsonfield/default.nix          | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/sqlalchemy-jsonfield/default.nix

diff --git a/pkgs/development/python-modules/sqlalchemy-jsonfield/default.nix b/pkgs/development/python-modules/sqlalchemy-jsonfield/default.nix
new file mode 100644
index 000000000000..54962387967d
--- /dev/null
+++ b/pkgs/development/python-modules/sqlalchemy-jsonfield/default.nix
@@ -0,0 +1,44 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, sqlalchemy
+, setuptools-scm
+, setuptools
+, tox
+, sphinx
+, pytest
+, pytest-cov
+, pytest-html
+, pytest-sugar
+, coverage
+, pymysql
+, psycopg2 }:
+
+buildPythonPackage rec {
+  pname = "sqlalchemy-jsonfield";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "penguinolog";
+    repo = "sqlalchemy_jsonfield";
+    rev = version;
+    sha256 = "015pl4z84spfw8389hk1szlm37jgw2basvbmzmkacdqi0685zx24";
+  };
+
+  SETUPTOOLS_SCM_PRETEND_VERSION = "v${version}";
+
+  nativeBuildInputs = [ setuptools-scm ];
+  propagatedBuildInputs = [ sqlalchemy setuptools ];
+  checkInputs = [ tox sphinx pytest pytest-cov pytest-html pytest-sugar coverage pymysql psycopg2 ];
+
+  checkPhase = ''
+    TOX_TESTENV_PASSENV="PYTHONPATH SETUPTOOLS_SCM_PRETEND_VERSION" tox -e functional
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/penguinolog/sqlalchemy_jsonfield";
+    description = "SQLALchemy JSONField implementation for storing dicts at SQL independently from JSON type support";
+    license = licenses.asl20;
+    maintainers = [ maintainers.ivan-tkatchev ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1728d9c8f947..37da17accc84 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8238,6 +8238,8 @@ in {
 
   SQLAlchemy-ImageAttach = callPackage ../development/python-modules/sqlalchemy-imageattach { };
 
+  sqlalchemy-jsonfield = callPackage ../development/python-modules/sqlalchemy-jsonfield { };
+
   sqlalchemy_migrate = callPackage ../development/python-modules/sqlalchemy-migrate { };
 
   sqlalchemy-utils = callPackage ../development/python-modules/sqlalchemy-utils { };
