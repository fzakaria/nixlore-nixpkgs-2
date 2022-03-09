From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] development/libraries/glibc: work around glibc tuple-parsing bug
Date: Wed, 09 Mar 2022 02:07:38 +0000
Message-ID: <163401.patch.4afd80af35e6@nixpkgs.nixlore.dev>
In-Reply-To: <163401@nixpkgs.nixlore.dev>
References: <163401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163401/commits/4afd80af35e6fb1d006f656e8d2b88df164438af
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glibc's configuration machinery cannot parse *-muslabi64, and fails
with a very cryptic error message.  This commit adds a
--host=mips64el-linux-musl to extraConfigureFlags (so it comes after
the --host= added by stdenv) in this case.
---
 pkgs/development/libraries/glibc/common.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index ffec9972d287..ddf7f59f5c1d 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -182,6 +182,14 @@ stdenv.mkDerivation ({
       "libc_cv_as_needed=no"
     ] ++ lib.optional withGd "--with-gd";
 
+  # Glibc's configuration machinery cannot parse *-muslabi64, and
+  # fails with a very cryptic error message.  This goes in
+  # extraConfigureFlags so it comes after the --host= added by stdenv,
+  # thereby overriding it.
+  extraConfigureFlags = if (stdenv.hostPlatform.isMusl && stdenv.hostPlatform.isMips64n64 && stdenv.hostPlatform.isLittleEndian) then [
+      "--host=mips64el-linux-musl"
+  ] else null;  # "if..then..else null" is used instead of "lib.optionals" to prevent mass-rebuilds
+
   makeFlags = [
     "OBJCOPY=${stdenv.cc.targetPrefix}objcopy"
   ];
