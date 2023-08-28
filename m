From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] apache-airflow: fixes to update scripts
Date: Mon, 28 Aug 2023 16:40:15 +0000
Message-ID: <252005.patch.42615694121a@nixpkgs.nixlore.dev>
In-Reply-To: <252005@nixpkgs.nixlore.dev>
References: <252005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252005/commits/42615694121a20c57a183aff105af47453aadb77
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adapt to package's new location
---
 pkgs/servers/apache-airflow/python-package.nix  | 2 +-
 pkgs/servers/apache-airflow/update-providers.py | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/apache-airflow/python-package.nix b/pkgs/servers/apache-airflow/python-package.nix
index 49b29495197a4..e15685e2f8a65 100644
--- a/pkgs/servers/apache-airflow/python-package.nix
+++ b/pkgs/servers/apache-airflow/python-package.nix
@@ -288,7 +288,7 @@ buildPythonPackage rec {
     update-source-version ${pname} "$new_version"
 
     # Update frontend
-    cd ./pkgs/development/python-modules/apache-airflow
+    cd ./pkgs/servers/apache-airflow
     curl -O https://raw.githubusercontent.com/apache/airflow/$new_version/airflow/www/yarn.lock
     curl -O https://raw.githubusercontent.com/apache/airflow/$new_version/airflow/www/package.json
     yarn2nix > yarn.nix
diff --git a/pkgs/servers/apache-airflow/update-providers.py b/pkgs/servers/apache-airflow/update-providers.py
index 16adc8f41ffc2..bf5fe3d1dc4f2 100755
--- a/pkgs/servers/apache-airflow/update-providers.py
+++ b/pkgs/servers/apache-airflow/update-providers.py
@@ -46,7 +46,7 @@ def get_file_from_github(version: str, path: str):
 
 
 def repository_root() -> Path:
-    return Path(os.path.dirname(sys.argv[0])) / "../../../.."
+    return Path(os.path.dirname(sys.argv[0])) / "../../.."
 
 
 def dump_packages() -> Dict[str, Dict[str, str]]:
