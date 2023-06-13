From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elfutils: revert "split debuginfod into its own output"
Date: Tue, 13 Jun 2023 17:07:24 +0000
Message-ID: <237595.patch.6b45fcc3a72c@nixpkgs.nixlore.dev>
In-Reply-To: <237595@nixpkgs.nixlore.dev>
References: <237595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237595/commits/6b45fcc3a72cb4a3954cce35485374ac9cccaf27
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit d7ccc25142f62b4c25a75ae016a1ff552cc446d4.

THe change broke builds of `gdb` and `linuxPackages_latest.systemtap`.
---
 pkgs/development/tools/misc/elfutils/default.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/development/tools/misc/elfutils/default.nix b/pkgs/development/tools/misc/elfutils/default.nix
index faf7496b25f9..83a30f3e6f17 100644
--- a/pkgs/development/tools/misc/elfutils/default.nix
+++ b/pkgs/development/tools/misc/elfutils/default.nix
@@ -41,8 +41,6 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     patchShebangs tests/*.sh
-  '' + lib.optionalString enableDebuginfod ''
-    sed -i '1i DESTDIR=$(debuginfod)' debuginfod/Makefile.in
   '' + lib.optionalString stdenv.hostPlatform.isRiscV ''
     # disable failing test:
     #
@@ -50,10 +48,7 @@ stdenv.mkDerivation rec {
     sed -i s/run-backtrace-dwarf.sh//g tests/Makefile.in
   '';
 
-  # debuginfod goes in its own output, as it increases closure size
-  # significantly by depending on gcc. Many uses, such as libbpf
-  # (depended on by systemd), don't need debuginfod.
-  outputs = [ "bin" "dev" "out" "man" ] ++ lib.optional enableDebuginfod "debuginfod";
+  outputs = [ "bin" "dev" "out" "man" ];
 
   # We need bzip2 in NativeInputs because otherwise we can't unpack the src,
   # as the host-bzip2 will be in the path.
