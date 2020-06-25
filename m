From: "Bruno Bigras" <bigras.bruno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.multicorn: init at 1.4.0
Date: Thu, 25 Jun 2020 18:58:36 +0000
Message-ID: <91510.patch.70d0ec40ca74@nixpkgs.nixlore.dev>
In-Reply-To: <91510@nixpkgs.nixlore.dev>
References: <91510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91510/commits/70d0ec40ca7422ace51e6275dd1c99c7e3c1b6d9
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/multicorn.nix                     | 45 +++++++++++++++++++
 pkgs/servers/sql/postgresql/ext/multicorn.nix | 33 ++++++++++++++
 pkgs/servers/sql/postgresql/packages.nix      |  2 +
 4 files changed, 81 insertions(+)
 create mode 100644 nixos/tests/multicorn.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/multicorn.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 1e065c804c72..3f385fc16031 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -206,6 +206,7 @@ in
   morty = handleTest ./morty.nix {};
   mosquitto = handleTest ./mosquitto.nix {};
   mpd = handleTest ./mpd.nix {};
+  multicorn = handleTest ./multicorn.nix {};
   mumble = handleTest ./mumble.nix {};
   munin = handleTest ./munin.nix {};
   mutableUsers = handleTest ./mutable-users.nix {};
diff --git a/nixos/tests/multicorn.nix b/nixos/tests/multicorn.nix
new file mode 100644
index 000000000000..52129ed16551
--- /dev/null
+++ b/nixos/tests/multicorn.nix
@@ -0,0 +1,45 @@
+import ./make-test-python.nix ({ pkgs, ...} :
+let
+  test-sql1 = pkgs.writeText "postgresql-test" ''
+    \set ON_ERROR_STOP on
+    CREATE SERVER multicorn_imap FOREIGN DATA WRAPPER multicorn options (wrapper 'multicorn.imapfdw.ImapFdw');
+  '';
+  test-sql2 = pkgs.writeText "postgresql-test" ''
+    \set ON_ERROR_STOP on
+    CREATE SERVER csv_srv FOREIGN DATA WRAPPER multicorn options (wrapper 'multicorn.csvfdw.CsvFdw');
+  '';
+in
+{
+  name = "multicorn";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ bbigras ];
+  };
+
+  nodes = {
+    master =
+      { pkgs, ... }:
+
+      {
+        services.postgresql = let mypg = pkgs.postgresql; in {
+            enable = true;
+            package = mypg;
+            extraPlugins = with mypg.pkgs; [
+              multicorn
+            ];
+        };
+      };
+  };
+
+  testScript = ''
+    start_all()
+    master.wait_for_unit("postgresql")
+    master.sleep(10)  # Hopefully this is long enough!!
+    master.succeed("sudo -u postgres psql -c 'CREATE EXTENSION multicorn;'")
+    master.succeed(
+        "cat ${test-sql1} | sudo -u postgres psql"
+    )
+    master.succeed(
+        "cat ${test-sql2} | sudo -u postgres psql"
+    )
+  '';
+})
diff --git a/pkgs/servers/sql/postgresql/ext/multicorn.nix b/pkgs/servers/sql/postgresql/ext/multicorn.nix
new file mode 100644
index 000000000000..5034150015b9
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/multicorn.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchFromGitHub, python, postgresql, which }:
+
+stdenv.mkDerivation rec {
+  pname = "multicorn";
+  version = "1.4.0";
+
+  nativeBuildInputs = [ python which ];
+  buildInputs = [ postgresql ];
+
+  src = fetchFromGitHub {
+    owner = "Segfault-Inc";
+    repo = "Multicorn";
+    rev = "v${version}";
+    sha256 = "1sp5cs92w2d6x5jz0gj5nif5ii1fp59djw43idcck4jf20hlxnf7";
+  };
+
+  preConfigure = ''
+    patchShebangs ./preflight-check.sh
+  '';
+
+  installPhase = ''
+    install -D multicorn.so                                         -t $out/lib
+    install -D {multicorn.control,sql/multicorn{--${version},}.sql} -t $out/share/postgresql/extension
+  '';
+
+  meta = with stdenv.lib; {
+    description = "PostgreSQL 9.1+ extension meant to make Foreign Data Wrapper development easy";
+    homepage = "https://multicorn.org/";
+    maintainers = with maintainers; [ bbigras ];
+    license = licenses.postgresql;
+    inherit (postgresql.meta) platforms;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/packages.nix b/pkgs/servers/sql/postgresql/packages.nix
index d4dafe7ddb14..1b3f8453e4cd 100644
--- a/pkgs/servers/sql/postgresql/packages.nix
+++ b/pkgs/servers/sql/postgresql/packages.nix
@@ -1,5 +1,7 @@
 self: super: {
 
+    multicorn = super.callPackage ./ext/multicorn.nix { };
+
     periods = super.callPackage ./ext/periods.nix { };
 
     postgis = super.callPackage ./ext/postgis.nix {
