From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jade: explicitly disable parallel builds
Date: Thu, 23 Dec 2021 23:30:28 +0000
Message-ID: <151927.patch.26e28f30a2b1@nixpkgs.nixlore.dev>
In-Reply-To: <151927@nixpkgs.nixlore.dev>
References: <151927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151927/commits/26e28f30a2b1f1501604052ef291255cc4283cae
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change enabling parallel builds fails as:

    ld: cannot find -lsp
    ld: cannot find -lspgrove
---
 pkgs/tools/text/sgml/jade/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/text/sgml/jade/default.nix b/pkgs/tools/text/sgml/jade/default.nix
index b58b4c62947d..8aeaaaa42494 100644
--- a/pkgs/tools/text/sgml/jade/default.nix
+++ b/pkgs/tools/text/sgml/jade/default.nix
@@ -21,6 +21,11 @@ stdenv.mkDerivation rec {
 
   NIX_CFLAGS_COMPILE = "-Wno-deprecated";
 
+  # Makefile is missing intra-library depends, fails build as:
+  # ld: cannot find -lsp
+  # ld: cannot find -lspgrove
+  enableParallelBuilding = false;
+
   preInstall = ''
     install -d -m755 "$out"/lib
   '';
