From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python310Packages.ihatemoney: 5.1.1 -> 5.2.0
Date: Mon, 25 Apr 2022 12:14:24 +0000
Message-ID: <170243.patch.9f4d90d7380b@nixpkgs.nixlore.dev>
In-Reply-To: <170243@nixpkgs.nixlore.dev>
References: <170243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170243/commits/9f4d90d7380b9bba88afd5f26ae76688cdda21c3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ihatemoney/default.nix     | 52 ++++++++-----------
 1 file changed, 23 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/python-modules/ihatemoney/default.nix b/pkgs/development/python-modules/ihatemoney/default.nix
index a16c6e48ce35..5092175b50cf 100644
--- a/pkgs/development/python-modules/ihatemoney/default.nix
+++ b/pkgs/development/python-modules/ihatemoney/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, isPy27
+, pythonOlder
 , nixosTests
 , fetchPypi
 , alembic
@@ -29,7 +29,6 @@
 , python-dateutil
 , pytz
 , requests
-, six
 , sqlalchemy
 , sqlalchemy-utils
 , sqlalchemy-continuum
@@ -39,68 +38,57 @@
 , psycopg2 # optional, for postgresql support
 , flask-testing
 , pytestCheckHook
-, fetchpatch
 }:
 
 buildPythonPackage rec {
   pname = "ihatemoney";
-  version = "5.1.1";
+  version = "5.2.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0gsqba9qbs1dpmfys8qpiahy4pbn4khcc6mgmdnhssmkjsb94sx6";
+    sha256 = "sha256-uQgZBbpqqbZYHpR+GwHWX0c7di2rVvEz0jPRY6+BkkQ=";
   };
 
-  disabled = isPy27;
-
   propagatedBuildInputs = [
     aniso8601
     Babel
     blinker
     cachetools
     click
+    debts
     dnspython
     email_validator
     flask
-    flask-babel
-    flask-cors
     flask_mail
     flask_migrate
+    flask_wtf
+    flask-babel
+    flask-cors
     flask-restful
     flask-talisman
-    flask_wtf
     idna
     itsdangerous
     jinja2
     Mako
     markupsafe
+    psycopg2
     python-dateutil
     pytz
     requests
-    six
+    sqlalchemy
     sqlalchemy-continuum
     werkzeug
     wtforms
-    psycopg2
-    debts
-  ];
-
-  patches = [
-    # fix build with wtforms 3. remove with next release
-    (fetchpatch {
-      url = "https://github.com/spiral-project/ihatemoney/commit/40ce32d9fa58a60d26a4d0df547b8deb709c330d.patch";
-      sha256 = "sha256-2ewOu21qhq/AOZaE9qrF5J6HH0h6ohFgjDb+BYjJnuQ=";
-      excludes = [ "setup.cfg" ];
-    })
   ];
 
   postPatch = ''
     substituteInPlace setup.cfg \
       --replace "cachetools>=4.1,<5" "cachetools>=4.1" \
-      --replace "Flask-WTF>=0.14.3,<1" "Flask-WTF>=0.14.3,<2" \
       --replace "SQLAlchemy>=1.3.0,<1.4" "SQLAlchemy>=1.3.0,<1.5" \
-      --replace "WTForms>=2.3.1,<2.4" "WTForms" \
-      --replace "Flask-Talisman>=0.8,<1" "Flask-Talisman>=0.8,<2" # https://github.com/spiral-project/ihatemoney/pull/1006
+      --replace "WTForms>=2.3.1,<3.1" "WTForms"
   '';
 
   checkInputs = [
@@ -116,9 +104,15 @@ buildPythonPackage rec {
     # Requires running service
     "test_notifications"
     "test_invite"
-    # Tests are failing
-    "BudgetTestCase"
-    "HistoryTestCase"
+    "test_access_other_projects"
+    "test_authentication"
+    "test_manage_bills"
+    "test_member_delete_method"
+    "test_membership"
+    "test_bill_add_remove_add"
+    "test_clear_ip_records"
+    "test_disable_clear_no_new_records"
+    "test_logs_for_common_actions"
     # Requires DNS resolution
     "test_invitation_email_failure"
   ];
@@ -128,8 +122,8 @@ buildPythonPackage rec {
   };
 
   meta = with lib; {
+    description = "Shared budget manager web application";
     homepage = "https://ihatemoney.org";
-    description = "A simple shared budget manager web application";
     license = licenses.beerware;
     maintainers = with maintainers; [ symphorien ];
   };
