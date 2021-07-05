From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql.pkgs.citus: init at 10.0.3
Date: Mon, 05 Jul 2021 00:23:35 +0000
Message-ID: <129284.patch.54886e121a01@nixpkgs.nixlore.dev>
In-Reply-To: <129284@nixpkgs.nixlore.dev>
References: <129284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129284/commits/54886e121a0192f9164e2a2e2125d58bfd56f666
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/citus.nix | 49 +++++++++++++++++++++++
 pkgs/servers/sql/postgresql/packages.nix  |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/ext/citus.nix

diff --git a/pkgs/servers/sql/postgresql/ext/citus.nix b/pkgs/servers/sql/postgresql/ext/citus.nix
new file mode 100644
index 000000000000..690852b0fd83
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/citus.nix
@@ -0,0 +1,49 @@
+{ stdenv
+, autoreconfHook
+, postgresql
+, curl
+, fetchFromGitHub
+, lz4
+, zstd
+, lib
+}:
+
+stdenv.mkDerivation rec {
+  pname = "citus";
+  version = "10.0.3";
+
+  src = fetchFromGitHub {
+    owner = "citusdata";
+    repo = "citus";
+    rev = "v${version}";
+    sha256 = "hzR4tQnws5kYyLY8xzoIiOEJrCQFj0t2d+lJg2c8/AE=";
+    fetchSubmodules = false;
+  };
+
+  buildInputs = [
+    postgresql
+    curl
+    lz4
+    zstd.out
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    zstd.dev
+  ];
+
+  # dirty hack to give us a clean install tree
+  installPhase = ''
+    make install DESTDIR=/tmp/citus
+    mkdir -p $out
+    mv /tmp/citus/nix/store/*/* $out
+  '';
+
+  meta = with lib; {
+    description = "Postgres Clustering";
+    homepage = "https://www.citusdata.com/";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ mkg20001 ];
+    inherit (postgresql.meta) platforms;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/packages.nix b/pkgs/servers/sql/postgresql/packages.nix
index 9cca7c8374bd..45cde122d600 100644
--- a/pkgs/servers/sql/postgresql/packages.nix
+++ b/pkgs/servers/sql/postgresql/packages.nix
@@ -4,6 +4,8 @@ self: super: {
       bison = self.bison_3_5;
     };
 
+    citus = super.callPackage ./ext/citus.nix { };
+
     periods = super.callPackage ./ext/periods.nix { };
 
     postgis = super.callPackage ./ext/postgis.nix { };
