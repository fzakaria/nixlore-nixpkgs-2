From: "Jacob Moody" <moody@posixcafe.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.lantern: init at 0.0.4
Date: Sat, 16 Sep 2023 18:51:11 +0000
Message-ID: <255519.patch.3349a8ee36b6@nixpkgs.nixlore.dev>
In-Reply-To: <255519@nixpkgs.nixlore.dev>
References: <255519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255519/commits/3349a8ee36b68d58f7435e962b880188c5c2f85c
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                   |  1 +
 nixos/tests/lantern.nix                     | 32 +++++++++++++++++++
 pkgs/servers/sql/postgresql/ext/lantern.nix | 34 +++++++++++++++++++++
 pkgs/servers/sql/postgresql/packages.nix    |  2 ++
 4 files changed, 69 insertions(+)
 create mode 100644 nixos/tests/lantern.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/lantern.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 30ea7c70026f..e9805c1ef522 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -424,6 +424,7 @@ in {
   kubo = runTest ./kubo.nix;
   ladybird = handleTest ./ladybird.nix {};
   languagetool = handleTest ./languagetool.nix {};
+  lantern = handleTest ./lantern.nix {};
   latestKernel.login = handleTest ./login.nix { latestKernel = true; };
   leaps = handleTest ./leaps.nix {};
   lemmy = handleTest ./lemmy.nix {};
diff --git a/nixos/tests/lantern.nix b/nixos/tests/lantern.nix
new file mode 100644
index 000000000000..bd1b9c377023
--- /dev/null
+++ b/nixos/tests/lantern.nix
@@ -0,0 +1,32 @@
+import ./make-test-python.nix ({ pkgs, ... }: {
+  name = "lantern";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ moody ];
+  };
+
+  nodes = {
+    master =
+      { pkgs, ... }:
+
+      {
+        services.postgresql = let mypg = pkgs.postgresql; in {
+          enable = true;
+          package = mypg;
+          extraPlugins = with mypg.pkgs; [
+            lantern
+          ];
+        };
+      };
+  };
+
+  testScript = ''
+    start_all()
+    master.wait_for_unit("postgresql")
+    master.sleep(10)  # Hopefully this is long enough!!
+    master.succeed("sudo -u postgres psql -c 'CREATE EXTENSION lantern;'")
+    master.succeed("sudo -u postgres psql -c 'CREATE TABLE small_world (id integer, vector real[3]);'")
+    master.succeed("sudo -u postgres psql -c \"INSERT INTO small_world (id, vector) VALUES (0, '{0,0,0}'), (1, '{0,0,1}');\"")
+    master.succeed("sudo -u postgres psql -c 'CREATE INDEX ON small_world USING hnsw (vector);'")
+    master.succeed("sudo -u postgres psql -c 'SET enable_seqscan = false; SELECT id, l2sq_dist(vector, ARRAY[0,0,0]) AS dist FROM small_world ORDER BY vector <-> ARRAY[0,0,0] LIMIT 1;'")
+  '';
+})
diff --git a/pkgs/servers/sql/postgresql/ext/lantern.nix b/pkgs/servers/sql/postgresql/ext/lantern.nix
new file mode 100644
index 000000000000..ec92ecc20a6a
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/lantern.nix
@@ -0,0 +1,34 @@
+{ lib, stdenv, fetchgit, cmake, postgresql, nixosTests }:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lantern";
+  version = "0.0.4";
+
+  src = fetchgit {
+    url = "https://github.com/lanterndata/lantern.git";
+    rev = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-SaRWJxM/Mi9eflT8C7LA987ItQRCKKES+hlhy9QXSV4=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ postgresql ];
+
+  installPhase = ''
+    install -D -t $out/lib lantern.so
+    install -D -t $out/share/postgresql/extension lantern-*.sql
+    install -D -t $out/share/postgresql/extension lantern.control
+  '';
+
+  passthru.tests.lantern = nixosTests.lantern;
+
+  meta = with lib; {
+    description = "Open-source PostgreSQL database extension to store vector data, generate embeddings, and handle vector search operations.";
+    homepage = "https://github.com/lanterndata/lantern";
+    changelog = "https://github.com/lanterndata/lantern/blob/main/CHANGELOG.md";
+    license = licenses.mit;
+    platforms = postgresql.meta.platforms;
+    broken = (stdenv.system == "x86_64-darwin"); # Dependencies use functions not available until mcOS 10.15
+    maintainers = [ maintainers.moody ];
+  };
+})
diff --git a/pkgs/servers/sql/postgresql/packages.nix b/pkgs/servers/sql/postgresql/packages.nix
index 64254e826154..d836621b388e 100644
--- a/pkgs/servers/sql/postgresql/packages.nix
+++ b/pkgs/servers/sql/postgresql/packages.nix
@@ -6,6 +6,8 @@ self: super: {
 
     jsonb_deep_sum = super.callPackage ./ext/jsonb_deep_sum.nix { };
 
+    lantern = super.callPackage ./ext/lantern.nix { };
+
     periods = super.callPackage ./ext/periods.nix { };
 
     postgis = super.callPackage ./ext/postgis.nix { };
