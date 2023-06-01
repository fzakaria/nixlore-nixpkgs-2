From: "Justin Wood" <me@ankhers.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] postgresql.pkgs.citus: init at 11.0.6
Date: Thu, 01 Jun 2023 19:19:44 +0000
Message-ID: <235441.patch.76a92010a353@nixpkgs.nixlore.dev>
In-Reply-To: <235441@nixpkgs.nixlore.dev>
References: <235441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235441/commits/76a92010a3536835948dea2f565faa79f8cc381e
X-GitHub-Login: HariAmoor-professional
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/citus.nix | 32 +++++++++++++++++++++++
 pkgs/servers/sql/postgresql/packages.nix  |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/ext/citus.nix

diff --git a/pkgs/servers/sql/postgresql/ext/citus.nix b/pkgs/servers/sql/postgresql/ext/citus.nix
new file mode 100644
index 000000000000..9d34bc98148c
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/citus.nix
@@ -0,0 +1,32 @@
+{ lib, stdenv, fetchFromGitHub, postgresql, curl, lz4 }:
+
+stdenv.mkDerivation rec {
+  pname = "citus";
+  version = "11.0.6";
+
+  src = fetchFromGitHub {
+    owner  = "citusdata";
+    repo   = "citus";
+    rev    = "v${version}";
+    sha256 = "zBygZLaFUnAkDEgrdeGwnWl1y+gIK4JWmB7gW482xx8=";
+  };
+
+  buildInputs = [ postgresql curl lz4 ];
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  preInstall = ''
+    mkdir -p $out
+  '';
+
+  passthru = {
+    versionCheck = postgresql.compareVersion "11" >= 0 && postgresql.compareVersion "14" < 0;
+  };
+
+  meta = with lib; {
+    description = "Transparent, distributed sharding and replication for PostgreSQL";
+    homepage    = https://www.citusdata.com/;
+    maintainers = with maintainers; [ ];
+    platforms   = platforms.linux;
+    license     = licenses.agpl3;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/packages.nix b/pkgs/servers/sql/postgresql/packages.nix
index 59a06ac11d48..8f7bd053b7a4 100644
--- a/pkgs/servers/sql/postgresql/packages.nix
+++ b/pkgs/servers/sql/postgresql/packages.nix
@@ -2,6 +2,8 @@ self: super: {
 
     age = super.callPackage ./ext/age.nix { };
 
+    citus = super.callPackage ./ext/citus.nix { };
+
     jsonb_deep_sum = super.callPackage ./ext/jsonb_deep_sum.nix { };
 
     periods = super.callPackage ./ext/periods.nix { };
