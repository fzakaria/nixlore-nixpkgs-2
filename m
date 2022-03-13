From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] netbox: init at 3.0.7
Date: Sun, 13 Mar 2022 23:53:21 +0000
Message-ID: <164057.patch.596bb410adaf@nixpkgs.nixlore.dev>
In-Reply-To: <164057@nixpkgs.nixlore.dev>
References: <164057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164057/commits/596bb410adaf6a6fcf9e5cd1951951e86cb526b1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Martin Weinelt <hexa@darmstadt.ccc.de>
---
 pkgs/servers/web-apps/netbox/default.nix      | 81 +++++++++++++++++++
 .../web-apps/netbox/test-with-sqlite3.patch   | 19 +++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 102 insertions(+)
 create mode 100644 pkgs/servers/web-apps/netbox/default.nix
 create mode 100644 pkgs/servers/web-apps/netbox/test-with-sqlite3.patch

diff --git a/pkgs/servers/web-apps/netbox/default.nix b/pkgs/servers/web-apps/netbox/default.nix
new file mode 100644
index 000000000000..e16615f4a1a0
--- /dev/null
+++ b/pkgs/servers/web-apps/netbox/default.nix
@@ -0,0 +1,81 @@
+{ lib
+, python3
+, fetchFromGitHub
+
+, configFile ? false
+}:
+
+let
+  python = python3.override {
+    packageOverrides = self: super: {
+      django = super.django_3;
+    };
+  };
+in
+
+with python.pkgs;
+
+buildPythonApplication rec {
+  pname = "netbox";
+  version = "3.0.7";
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner = "netbox-community";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "15231llr36nx6karqdhl3vvcan7g0hxwjxkf40vyalrnavrrh5v4";
+  };
+
+  propagatedBuildInputs = [
+    django
+    django-cors-headers
+    django-debug-toolbar
+    django-filter
+    django-graphiql-debug-toolbar
+    django-mptt
+    django-pglocks
+    django-prometheus
+    django-redis
+    django-rq
+    django-tables2
+    django-taggit
+    django-timezone-field
+    djangorestframework
+    drf-yasg
+    graphene-django
+    jinja2
+    jsonschema
+    markdown
+    markdown-include
+    netaddr
+    packaging
+    pillow
+    psycopg2
+    pyyaml
+    svgwrite
+    tablib
+  ];
+
+  installPhase = ''
+    install -d $out/opt/netbox
+    cp -r netbox/* $out/opt/netbox
+  '';
+
+  postInstall = lib.optionalString (configFile) ''
+    cp ${configFile} $out/opt/netbox/netbox/configuration.py
+  '';
+
+  doCheck = false; # testing requires a running postgresql instance
+
+  passthru = {
+    pythonPath = lib.makeLibPath propagatedBuildInputs;
+  };
+
+  meta = with lib; {
+    description = "Infrastructure resource modeling for network automation";
+    homepage = "https://github.com/netbox-community/netbox";
+    license = licenses.asl20;
+    maintainers = with maihntainers; [ hexa ];
+  };
+}
diff --git a/pkgs/servers/web-apps/netbox/test-with-sqlite3.patch b/pkgs/servers/web-apps/netbox/test-with-sqlite3.patch
new file mode 100644
index 000000000000..7e004aab5ad1
--- /dev/null
+++ b/pkgs/servers/web-apps/netbox/test-with-sqlite3.patch
@@ -0,0 +1,19 @@
+diff --git a/netbox/netbox/configuration.testing.py b/netbox/netbox/configuration.testing.py
+index 59529b80c..acb14c475 100644
+--- a/netbox/netbox/configuration.testing.py
++++ b/netbox/netbox/configuration.testing.py
+@@ -6,12 +6,8 @@
+ ALLOWED_HOSTS = ['*']
+ 
+ DATABASE = {
+-    'NAME': 'netbox',
+-    'USER': 'netbox',
+-    'PASSWORD': 'netbox',
+-    'HOST': 'localhost',
+-    'PORT': '',
+-    'CONN_MAX_AGE': 300,
++    'ENGINE': 'sqlite3',
++    'NAME': ':memory:',
+ }
+ 
+ PLUGINS = [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ca55821a01eb..a14d9d5abcac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20818,6 +20818,8 @@ with pkgs;
 
   networkaudiod = callPackage ../servers/networkaudiod { };
 
+  netbox = callPackage ../servers/web-apps/netbox { };
+
   unifiedpush-common-proxies = callPackage ../servers/unifiedpush-common-proxies { };
 
   unit = callPackage ../servers/http/unit { };
