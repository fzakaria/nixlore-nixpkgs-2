From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] package-management/nix: linker flag for nix>=2.4 targeting static mips64el
Date: Sat, 19 Mar 2022 08:52:29 +0000
Message-ID: <164835.patch.0f182847d3eb@nixpkgs.nixlore.dev>
In-Reply-To: <164835@nixpkgs.nixlore.dev>
References: <164835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164835/commits/0f182847d3ebf3d0068f31e547fe9dc4bba5a29e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds the linker flag "-melf64ltsmip" to statically-linked
cross-builds of nix>=2.4 targeting mips64el.  Without this linker flag,
statically linked mips64el-linux-musl cross-builds of nix>=2.4 fail
linking libutil:

 mips64el-unknown-linux-musl-ld: failed to merge target specific data of file src/libutil/xml-writer.o
 mips64el-unknown-linux-musl-ld: attempt to do relocatable link with elf64-tradlittlemips input and elf32-ntradlittlemips output
 mips64el-unknown-linux-musl-ld: src/libutil/affinity.o: file class ELFCLASS64 incompatible with ELFCLASS32
 mips64el-unknown-linux-musl-ld: final link failed: file in wrong format
---
 pkgs/tools/package-management/nix/common.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
index 2161ea3c309f..4518b4b93bf6 100644
--- a/pkgs/tools/package-management/nix/common.nix
+++ b/pkgs/tools/package-management/nix/common.nix
@@ -118,6 +118,13 @@ stdenv.mkDerivation {
     (lib.optionalString enableStatic "-lssl -lbrotlicommon -lssh2 -lz -lnghttp2 -lcrypto")
     # https://github.com/NixOS/nix/commits/74b4737d8f0e1922ef5314a158271acf81cd79f8
     (lib.optionalString (stdenv.hostPlatform.system == "armv5tel-linux" || stdenv.hostPlatform.system == "armv6l-linux") "-latomic")
+  ] ++ lib.optionals (atLeast24 && stdenv.hostPlatform.isMips64 && stdenv.hostPlatform.isLittleEndian && enableStatic) [
+    "-melf64ltsmip"
+    # without this flag, statically linked mips64el-linux-musl cross-builds of nix>=2.4 fail linking libutil:
+    #   mips64el-unknown-linux-musl-ld: failed to merge target specific data of file src/libutil/xml-writer.o
+    #   mips64el-unknown-linux-musl-ld: attempt to do relocatable link with elf64-tradlittlemips input and elf32-ntradlittlemips output
+    #   mips64el-unknown-linux-musl-ld: src/libutil/affinity.o: file class ELFCLASS64 incompatible with ELFCLASS32
+    #   mips64el-unknown-linux-musl-ld: final link failed: file in wrong format
   ];
 
   preConfigure =
