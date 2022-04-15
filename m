From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/31] libnftnl: Fix clang build
Date: Fri, 15 Apr 2022 20:54:53 +0000
Message-ID: <168830.patch.91aa56d8f025@nixpkgs.nixlore.dev>
In-Reply-To: <168830@nixpkgs.nixlore.dev>
References: <168830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168830/commits/91aa56d8f02528cdc4983b13eeb8224705a94f55
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libnftnl/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/libraries/libnftnl/default.nix b/pkgs/development/libraries/libnftnl/default.nix
index 2c351181ee22..7d79326822a0 100644
--- a/pkgs/development/libraries/libnftnl/default.nix
+++ b/pkgs/development/libraries/libnftnl/default.nix
@@ -12,6 +12,19 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ libmnl ];
 
+  # Avoid
+  #
+  # # object.c:399:19: error: no member named '__builtin___snprintf_chk' in 'struct obj_ops'
+  # #                 ret = obj->ops->snprintf(buf + offset, remain, flags, obj);
+  preConfigure = lib.optionalString stdenv.cc.isClang ''
+    for f in $(find include src -type f | grep -E '\.(c|h)$'); do
+      substituteInPlace "$f" \
+        --replace snprintf op_snprintf
+    done
+  '';
+
+  enableParallelBuilding = true;
+
   meta = with lib; {
     description = "A userspace library providing a low-level netlink API to the in-kernel nf_tables subsystem";
     homepage = "http://netfilter.org/projects/libnftnl";
