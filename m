From: "Justin Wood" <me@ankhers.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Use fetchFromGitHub to get cockroach code
Date: Wed, 29 Dec 2021 21:29:00 +0000
Message-ID: <152626.patch.8aad2fff1591@nixpkgs.nixlore.dev>
In-Reply-To: <152626@nixpkgs.nixlore.dev>
References: <152626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152626/commits/8aad2fff1591bad77eba8ff49baa0bc1fad36e4d
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/cockroachdb/default.nix |  4 ++--
 pkgs/servers/sql/cockroachdb/generic.nix | 19 ++++++++++++++-----
 2 files changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/sql/cockroachdb/default.nix b/pkgs/servers/sql/cockroachdb/default.nix
index 21203b8a75a1..638b20e12c6e 100644
--- a/pkgs/servers/sql/cockroachdb/default.nix
+++ b/pkgs/servers/sql/cockroachdb/default.nix
@@ -19,7 +19,7 @@
   # EOL: 2023-05-16
   cockroachdb_21_2 = callPackage ./generic.nix {
     version = "21.2.4";
-    sha256 = "1zflfn4fszg6b1g2z3pw16gni6aismm35n3d87vchasb1l5gvryx";
-    patches = [ ./redacted.patch ];
+    sha256 = "02qhi0hk7yxzx3r0m190piib2582j31mr3as7zpg17igs852xm7k";
+    # patches = [ ./redacted.patch ];
   };
 }
diff --git a/pkgs/servers/sql/cockroachdb/generic.nix b/pkgs/servers/sql/cockroachdb/generic.nix
index c08e2df7c035..c8256fc15e4d 100644
--- a/pkgs/servers/sql/cockroachdb/generic.nix
+++ b/pkgs/servers/sql/cockroachdb/generic.nix
@@ -1,15 +1,24 @@
-{ lib, stdenv, buildGoModule, fetchurl, cmake, xz, which, autoconf, ncurses6
-, libedit, libunwind, installShellFiles, removeReferencesTo, go, version, sha256
-, patches ? [ ] }:
+{ lib, stdenv, buildGoModule, fetchurl, fetchFromGitHub, cmake, xz, which
+, autoconf, ncurses6, libedit, libunwind, installShellFiles, removeReferencesTo
+, go, version, sha256, patches ? [ ] }:
 
 buildGoModule rec {
   pname = "cockroach";
   inherit version;
 
-  src = fetchurl {
-    url = "https://binaries.cockroachdb.com/cockroach-v${version}.src.tgz";
+  # src = fetchurl {
+  #   url = "https://binaries.cockroachdb.com/cockroach-v${version}.src.tgz";
+  #   inherit sha256;
+  # };
+
+  src = fetchFromGitHub {
+    owner = "cockroachdb";
+    repo = "cockroach";
+    rev = "v${version}";
+    fetchSubmodules = true;
     inherit sha256;
   };
+
   vendorSha256 = null;
 
   NIX_CFLAGS_COMPILE = lib.optionals stdenv.cc.isGNU [
