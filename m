From: "Florian Klein" <florian.klein@free.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Create pgsql-http.nix
Date: Thu, 02 Dec 2021 18:21:43 +0000
Message-ID: <148311.patch.9b5ec210f2b8@nixpkgs.nixlore.dev>
In-Reply-To: <148311@nixpkgs.nixlore.dev>
References: <148311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148311/commits/9b5ec210f2b8f6b4e2c658949c80e9b7e060e0b1
X-GitHub-Login: docteurklein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../servers/sql/postgresql/ext/pgsql-http.nix | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/ext/pgsql-http.nix

diff --git a/pkgs/servers/sql/postgresql/ext/pgsql-http.nix b/pkgs/servers/sql/postgresql/ext/pgsql-http.nix
new file mode 100644
index 000000000000..f7e0ccbc7295
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/pgsql-http.nix
@@ -0,0 +1,29 @@
+{ lib, stdenv, fetchFromGitHub, postgresql }:
+
+stdenv.mkDerivation rec {
+  pname = "pgsql-http";
+  version = "1.3.1";
+
+  src = fetchFromGitHub {
+    owner = "pramsey";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1jl6rpys24qxhkv3q798pp9v03z2z7gswivp19yria9xr3bg6wjv";
+  };
+
+  buildInputs = [ postgresql curl.dev ];
+
+  installPhase = ''
+    install -D -t $out/lib http.so
+    install -D -t $out/share/postgresql/extension sql/http-*.sql
+    install -D -t $out/share/postgresql/extension http.control
+  '';
+
+  meta = with lib; {
+    description = "HTTP client for PostgreSQL, retrieve a web page from inside the database.";
+    homepage = "https://github.com/pramsey/pgsql-http";
+    changelog = "https://github.com/pramsey/pgsql-http/releases/tag/v${version}";
+    license = licenses.postgresql;
+    platforms = postgresql.meta.platforms;
+  };
+}
