From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] abuild: put findutils in nativeBuildInputs explicitly
Date: Tue, 14 Jun 2022 21:21:29 +0000
Message-ID: <177682.patch.711b1044ef32@nixpkgs.nixlore.dev>
In-Reply-To: <177682@nixpkgs.nixlore.dev>
References: <177682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177682/commits/711b1044ef32f4fca2f3dec9477213ea7e6df562
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #168413 causes `setup.sh` to invoke `find`; this broke abuild,
because when `setup.sh` runs for abuild, $busybox/bin/find appears
earlier in `$PATH` than `$findutils/bin/find`.

Let's fix this by explicitly adding `findutils` to
`nativeBuildInputs`, which causes its `find` to appear earlier in the
`$PATH`.
---
 pkgs/development/tools/abuild/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/abuild/default.nix b/pkgs/development/tools/abuild/default.nix
index a597213b866c..0a7c1f60a142 100644
--- a/pkgs/development/tools/abuild/default.nix
+++ b/pkgs/development/tools/abuild/default.nix
@@ -4,6 +4,7 @@
 , makeWrapper
 , pkg-config
 , file
+, findutils
 , scdoc
 , openssl
 , zlib
@@ -39,6 +40,7 @@ stdenv.mkDerivation rec {
   ];
 
   nativeBuildInputs = [
+    findutils   # ensure setup.sh uses $findutils/bin/find, not $busybox/bin/find
     pkg-config
     scdoc
     makeWrapper
