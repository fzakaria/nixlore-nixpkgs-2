From: "max-amb" <maxpeterambaum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anisette-server: init at v0.1.1
Date: Mon, 31 Jul 2023 13:24:38 +0000
Message-ID: <246351.patch.1908a1b467ff@nixpkgs.nixlore.dev>
In-Reply-To: <246351@nixpkgs.nixlore.dev>
References: <246351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246351/commits/1908a1b467ffa1458bc2e8cdf72e19ff22786e87
X-GitHub-Login: max-amb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/anisette-server/default.nix | 32 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/tools/misc/anisette-server/default.nix

diff --git a/pkgs/tools/misc/anisette-server/default.nix b/pkgs/tools/misc/anisette-server/default.nix
new file mode 100644
index 000000000000..819a97eccebd
--- /dev/null
+++ b/pkgs/tools/misc/anisette-server/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, stdenv
+, fetchurl
+, openssl
+, rustfmt
+, rustPlatform
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "anisette-server";
+  version = "0.1.1";
+
+  src = fetchurl {
+    url = "https://github.com/max-amb/anisette-server/archive/refs/tags/v${version}.tar.gz";
+    hash = "sha256-2LuRRmjDFE8v9xDoo4clVKmcPS/jv4QQzkxtcgCQKvI=";
+  };
+
+  cargoSha256 = "sha256-oxFWy9ETHcrzS89aL26/GIJH7oeW3UKNrghueqL38k0=";
+
+  OPENSSL_INCLUDE_DIR = "${openssl.dev}/include";
+  OPENSSL_LIB_DIR = "${lib.getLib openssl}/lib";
+
+  nativeBuildInputs = [ rustfmt ];
+
+  meta = with lib; {
+    homepage = "https://github.com/max-amb/anisette-server";
+    description = "anisette-server is a simple program to streamline the management of the docker crate nyamisty/alt_anisette_server";
+    license = licenses.gpl3Only;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ max-amb ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a08f52d34bc4..8aed5575a87e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -250,6 +250,8 @@ with pkgs;
 
   ani-cli = callPackage ../applications/video/ani-cli { };
 
+  anisette-server = callPackage ../tools/misc/anisette-server { };
+
   dra-cla = callPackage ../applications/video/dra-cla { };
 
   anime-downloader = callPackage ../applications/video/anime-downloader { };
