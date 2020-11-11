From: "Scott Worley" <scottworley@scottworley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/timescaledb: Init
Date: Wed, 11 Nov 2020 22:27:58 +0000
Message-ID: <103507.patch.d2e837c0050f@nixpkgs.nixlore.dev>
In-Reply-To: <103507@nixpkgs.nixlore.dev>
References: <103507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103507/commits/d2e837c0050f420dfceb412085ddd7bfd9709b38
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/timescaledb.nix | 41 +++++++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 nixos/tests/timescaledb.nix

diff --git a/nixos/tests/timescaledb.nix b/nixos/tests/timescaledb.nix
new file mode 100644
index 000000000000..b2b3585ac934
--- /dev/null
+++ b/nixos/tests/timescaledb.nix
@@ -0,0 +1,41 @@
+{ system ? builtins.currentSystem, config ? { }
+, pkgs ? import ../.. { inherit system config; } }:
+
+let
+  inherit (import ../lib/testing-python.nix { inherit system pkgs; }) makeTest;
+
+  # Test script from https://docs.timescale.com/latest/getting-started/creating-hypertables
+  test-sql = pkgs.writeText "timescaledb-test" ''
+    CREATE EXTENSION IF NOT EXISTS timescaledb;
+    CREATE TABLE conditions (
+      time        TIMESTAMPTZ       NOT NULL,
+      location    TEXT              NOT NULL,
+      temperature DOUBLE PRECISION  NULL,
+      humidity    DOUBLE PRECISION  NULL
+    );
+    SELECT create_hypertable('conditions', 'time');
+    INSERT INTO conditions(time, location, temperature, humidity)
+      VALUES (NOW(), 'office', 70.0, 50.0);
+    SELECT * FROM conditions ORDER BY time DESC LIMIT 100;
+  '';
+in makeTest {
+  name = "timescaledb-test";
+  meta = with pkgs.stdenv.lib.maintainers; { maintainers = [ chkno ]; };
+
+  machine = {
+    services.postgresql = {
+      enable = true;
+      extraPlugins = [ pkgs.timescaledb ];
+      settings.shared_preload_libraries = "timescaledb";
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("postgresql")
+    machine.succeed(
+        "cat ${test-sql} | sudo -u postgres psql",
+        '[[ "$(sudo -u postgres psql postgres -tAc "SELECT * FROM conditions ORDER BY time DESC LIMIT 100")" == *"|office|70|50" ]]',
+    )
+  '';
+
+}
