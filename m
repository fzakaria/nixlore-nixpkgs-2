From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgbadger: init at 11.5
Date: Sat, 08 May 2021 16:19:28 +0000
Message-ID: <122209.patch.3633df88c221@nixpkgs.nixlore.dev>
In-Reply-To: <122209@nixpkgs.nixlore.dev>
References: <122209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122209/commits/3633df88c221dffb163915e5566f6a9c6e2dfb5d
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/pgbadger/default.nix | 34 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/tools/misc/pgbadger/default.nix

diff --git a/pkgs/tools/misc/pgbadger/default.nix b/pkgs/tools/misc/pgbadger/default.nix
new file mode 100644
index 000000000000..0b0f793b479f
--- /dev/null
+++ b/pkgs/tools/misc/pgbadger/default.nix
@@ -0,0 +1,34 @@
+{ lib, perlPackages, buildPerlPackage, fetchFromGitHub, which, bzip2 }:
+buildPerlPackage rec {
+    pname = "pgbadger";
+    version = "11.5";
+    src = fetchFromGitHub {
+        owner = "darold";
+        repo = "pgbadger";
+        rev = "v${version}";
+        sha256 = "sha256-9c5GAVDNACVzqpXjR8HwI3YU4Wz6ATB7Qxgq4YlEzQk=";
+    };
+
+    postPatch = ''
+      patchShebangs ./pgbadger
+    '';
+
+    outputs = [ "out" ];
+
+    DESTDIR = placeholder "out";
+
+    buildInputs = [
+      which bzip2
+    ];
+
+    propagatedBuildInputs = with perlPackages; [
+        JSONXS TextCSV
+    ];
+
+    meta = {
+        homepage = "https://github.com/darold/pgbadger";
+        description = "A fast PostgreSQL Log Analyzer";
+        license = lib.licenses.postgresql;
+        maintainers = lib.teams.determinatesystems.members;
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a9fe3a786b2d..1d8f7e7ba9f9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7024,6 +7024,8 @@ in
 
   pasystray = callPackage ../tools/audio/pasystray { };
 
+  pgbadger = callPackage ../tools/misc/pgbadger { };
+
   phash = callPackage ../development/libraries/phash { };
 
   pnmixer = callPackage ../tools/audio/pnmixer { };
