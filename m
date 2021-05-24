From: "netcrns" <jason.wing@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] postgresqlPackages.pg_rational: init at 0.0.2
Date: Mon, 24 May 2021 12:41:27 +0000
Message-ID: <124257.patch.a6fce282ada7@nixpkgs.nixlore.dev>
In-Reply-To: <124257@nixpkgs.nixlore.dev>
References: <124257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124257/commits/a6fce282ada7f15b0256fa0502ef2ebf8a47ae46
X-GitHub-Login: netcrns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sql/postgresql/ext/pg_rational.nix        | 40 +++++++++++++++++++
 pkgs/servers/sql/postgresql/packages.nix      |  2 +
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 43 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/ext/pg_rational.nix

diff --git a/pkgs/servers/sql/postgresql/ext/pg_rational.nix b/pkgs/servers/sql/postgresql/ext/pg_rational.nix
new file mode 100644
index 000000000000..68113a4ad75d
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/pg_rational.nix
@@ -0,0 +1,40 @@
+{ stdenv
+, fetchFromGitHub
+, lib
+, postgresql
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pg_rational";
+  version = "0.0.2";
+
+  src = fetchFromGitHub {
+    owner = "begriffs";
+    repo = "pg_rational";
+    rev = "v${version}";
+    sha256 = "sha256-Sp5wuX2nP3KGyWw7MFa11rI1CPIKIWBt8nvBSsASIEw=";
+  };
+
+  buildInputs = [
+    postgresql
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{lib,share/postgresql/extension}
+
+    cp *.so      $out/lib
+    cp *.sql     $out/share/postgresql/extension
+    cp *.control $out/share/postgresql/extension
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Precise fractional arithmetic for PostgreSQL";
+    homepage = "https://github.com/begriffs/pg_rational";
+    maintainers = with maintainers; [ netcrns ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/packages.nix b/pkgs/servers/sql/postgresql/packages.nix
index 0c8f0e642a62..9cca7c8374bd 100644
--- a/pkgs/servers/sql/postgresql/packages.nix
+++ b/pkgs/servers/sql/postgresql/packages.nix
@@ -14,6 +14,8 @@ self: super: {
 
     pg_ed25519 = super.callPackage ./ext/pg_ed25519.nix { };
 
+    pg_rational = super.callPackage ./ext/pg_rational.nix { };
+
     pg_repack = super.callPackage ./ext/pg_repack.nix { };
 
     pg_similarity = super.callPackage ./ext/pg_similarity.nix { };
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8c5a5b01c3f4..13be1e3aca25 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -603,6 +603,7 @@ mapAliases ({
   cstore_fdw = postgresqlPackages.cstore_fdw;
   pg_hll = postgresqlPackages.pg_hll;
   pg_cron = postgresqlPackages.pg_cron;
+  pg_rational = postgresqlPackages.pg_rational;
   pg_topn = postgresqlPackages.pg_topn;
   pinentry_curses = pinentry-curses; # added 2019-10-14
   pinentry_emacs = pinentry-emacs; # added 2019-10-14
