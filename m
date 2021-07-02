From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] pgadmin4: init at 5.4
Date: Fri, 02 Jul 2021 12:24:57 +0000
Message-ID: <128986.patch.1ead8774f925@nixpkgs.nixlore.dev>
In-Reply-To: <128986@nixpkgs.nixlore.dev>
References: <128986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128986/commits/1ead8774f92585b8f442442b09d300e9dd52d199
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pgadmin/default.nix | 73 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  4 +-
 2 files changed, 76 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/admin/pgadmin/default.nix

diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
new file mode 100644
index 000000000000..97678b64a2b3
--- /dev/null
+++ b/pkgs/tools/admin/pgadmin/default.nix
@@ -0,0 +1,73 @@
+{ stdenv
+, lib
+, python3
+, fetchurl
+, zlib
+, python3Packages
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "pgadmin";
+  version = "5.4";
+
+  src = fetchurl {
+    url = "https://ftp.postgresql.org/pub/pgadmin/pgadmin4/v${version}/source/pgadmin4-${version}.tar.gz";
+    sha256 = "N0+fnS0ndH/bqwVMra6kSvKoxRCGPCvLs8aZ0PvWv0o=";
+  };
+
+  # from Dockerfile
+  CPPFLAGS="-DPNG_ARM_NEON_OPT=0";
+
+  format = "other";
+
+  postPatch = ''
+    # sed -r 's|LC_ALL=en_US.UTF-8.* Makefile.sphinx .*$|true|g' -i Makefile
+    patchShebangs .
+  '';
+
+  buildInputs = [
+    zlib
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    flask
+    flask-gravatar
+    flask_login
+    flask_mail
+    flask_migrate
+    flask_sqlalchemy
+    flask_wtf
+    flask-compress
+    passlib
+    pytz
+    simplejson
+    six
+    (lib.hiPrio speaklater3)
+    sqlparse
+    wtforms
+    flask-paranoid
+    psutil
+    psycopg2
+    python-dateutil
+    sqlalchemy
+    itsdangerous
+    flask-security-too
+    bcrypt
+    cryptography
+    sshtunnel
+    ldap3
+    flask-babelex
+    gssapi
+    flask-socketio
+    eventlet
+    httpagentparser
+    user-agents
+  ];
+
+  meta = with lib; {
+    description = "Administration and development platform for PostgreSQL";
+    homepage = "https://www.pgadmin.org/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ mkg20001 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1e3d3178ea0b..b35493b4d1a5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31183,7 +31183,9 @@ in
 
   pgmanage = callPackage ../applications/misc/pgmanage { };
 
-  pgadmin = callPackage ../applications/misc/pgadmin {
+  pgadmin4 = callPackage ../tools/admin/pgadmin { };
+
+  pgadmin3 = callPackage ../applications/misc/pgadmin {
     openssl = openssl_1_0_2;
   };
 
