From: "Gaelan Steele" <gbs@canishe.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] glibc: unset NIX_COREFOUNDATION_RPATH
Date: Thu, 12 Nov 2020 00:32:39 +0000
Message-ID: <103517.patch.8f9ac602bc47@nixpkgs.nixlore.dev>
In-Reply-To: <103517@nixpkgs.nixlore.dev>
References: <103517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103517/commits/8f9ac602bc476e466d72f13e6933ac029e696c62
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When cross-compiling glibc from darwin to Linux, if
NIX_COREFOUNDATION_RPATH is set, the resulting ld.so ends up with an
RPATH of [], instead of no RPATH at all; this causes ld.so to fail with
an assertion.

I'm not sure if this is the best place to fix this, but it gets
cross-compilation working for now.
---
 pkgs/development/libraries/glibc/common.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index 3de840d4e3c6..02d36a9357ac 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -206,6 +206,8 @@ stdenv.mkDerivation ({
 
 
   '' + lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
+    unset NIX_COREFOUNDATION_RPATH
+
     sed -i s/-lgcc_eh//g "../$sourceRoot/Makeconfig"
 
     cat > config.cache << "EOF"
