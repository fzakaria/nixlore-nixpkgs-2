From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] passim: init unstable-2023-07-31
Date: Mon, 07 Aug 2023 01:12:00 +0000
Message-ID: <247616.patch.b19939438688@nixpkgs.nixlore.dev>
In-Reply-To: <247616@nixpkgs.nixlore.dev>
References: <247616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247616/commits/b19939438688281ebc77633338b55a0ab3c2b0c2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/passim/default.nix | 22 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/servers/passim/default.nix

diff --git a/pkgs/servers/passim/default.nix b/pkgs/servers/passim/default.nix
new file mode 100644
index 000000000000..a07dcd9fadb3
--- /dev/null
+++ b/pkgs/servers/passim/default.nix
@@ -0,0 +1,22 @@
+{ lib, stdenv, fetchFromGitHub, cmake, meson, ninja, pkg-config, glib
+, gobject-introspection, python3, systemd }:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "passim";
+  version = "unstable-2023-07-31";
+  src = fetchFromGitHub {
+    owner = "hughsie";
+    repo = "passim";
+    rev = "ea75eee265cf6694c98e75b7e2ae2e3cd8f413ae";
+    hash = "sha256-pHH/nVFTQiK14loLcoCmh8iOkFh4KU5i+9ZEutoCpCA=";
+  };
+  nativeBuildInputs = [ meson ninja pkg-config python3 ];
+  buildInputs = [ glib gobject-introspection systemd ];
+  mesonFlags = [ "-Dsystemd_root_prefix=$out" ];
+  meta = finalAttrs.src.meta // {
+    description = "A local caching server";
+    homepage = "https://github.com/hughsie/passim";
+    license = lib.licenses.lgpl21;
+    maintainers = with lib.maintainers; [ ehmry ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8fd7bd173820..f277051b7222 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11802,6 +11802,8 @@ with pkgs;
 
   tautulli = python3Packages.callPackage ../servers/tautulli { };
 
+  passim = callPackage ../servers/passim { };
+
   pleroma = callPackage ../servers/pleroma { };
 
   plfit = callPackage ../tools/misc/plfit {
