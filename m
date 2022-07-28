From: "Francesco Zanini" <francesco@zanini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgbackrest: init at 2.41
Date: Thu, 28 Jul 2022 19:46:48 +0000
Message-ID: <183465.patch.d72eb969b070@nixpkgs.nixlore.dev>
In-Reply-To: <183465@nixpkgs.nixlore.dev>
References: <183465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183465/commits/d72eb969b070d8b3e6bfaba908577aa7656d197b
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/pgbackrest/default.nix | 39 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/tools/backup/pgbackrest/default.nix

diff --git a/pkgs/tools/backup/pgbackrest/default.nix b/pkgs/tools/backup/pgbackrest/default.nix
new file mode 100644
index 000000000000..7e66c4fb8d4e
--- /dev/null
+++ b/pkgs/tools/backup/pgbackrest/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, pkg-config
+, postgresql
+, openssl
+, lz4
+, bzip2
+, libxml2
+, zlib
+, zstd
+, libyaml
+}:
+stdenv.mkDerivation rec {
+  pname = "pgbackrest";
+  version = "2.41";
+
+  src = fetchFromGitHub {
+    owner = "pgbackrest";
+    repo = "pgbackrest";
+    rev = "release/${version}";
+    sha256 = "sha256-AaFctLXhzq3Wk+KjxskxazpNEX7UAmXeiJxhYXYwksk=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ postgresql openssl lz4 bzip2 libxml2 zlib zstd libyaml ];
+
+  postUnpack = ''
+    sourceRoot+=/src
+  '';
+
+  meta = with lib; {
+    description = "Reliable PostgreSQL backup & restore";
+    homepage = "https://pgbackrest.org/";
+    changelog = "https://github.com/pgbackrest/pgbackrest/releases";
+    license = licenses.mit;
+    maintainers = with maintainers; [ zaninime ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 225b1b7818b5..2626fe39fa51 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7551,6 +7551,8 @@ with pkgs;
 
   pgf_graphics = callPackage ../tools/graphics/pgf { };
 
+  pgbackrest = callPackage ../tools/backup/pgbackrest { };
+
   pgformatter = callPackage ../development/tools/pgformatter { };
 
   pgloader = callPackage ../development/tools/pgloader { };
