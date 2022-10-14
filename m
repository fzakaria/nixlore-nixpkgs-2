From: "Giulio De Pasquale" <depasquale+git@giugl.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libnftnl: Disable -fortify when cross-compiling and using Clang
Date: Fri, 14 Oct 2022 13:35:14 +0000
Message-ID: <195975.patch.e40905caf475@nixpkgs.nixlore.dev>
In-Reply-To: <195975@nixpkgs.nixlore.dev>
References: <195975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195975/commits/e40905caf4757a706eb283aacd0e41e7c61bdcdd
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libnftnl/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/libnftnl/default.nix b/pkgs/development/libraries/libnftnl/default.nix
index 29a36518aaf1..c9546a0c0018 100644
--- a/pkgs/development/libraries/libnftnl/default.nix
+++ b/pkgs/development/libraries/libnftnl/default.nix
@@ -11,6 +11,13 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ libmnl ];
+  
+  # Avoid
+  #
+  # # object.c:399:19: error: no member named '__builtin___snprintf_chk' in 'struct obj_ops'
+  hardeningDisable = lib.optional
+    (stdenv.cc.isClang && stdenv.hostPlatform != stdenv.buildPlatform)
+    "fortify";
 
   enableParallelBuilding = true;
 
