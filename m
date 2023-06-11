From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] elfutils: split debuginfod into its own output
Date: Sun, 11 Jun 2023 19:00:17 +0000
Message-ID: <237233.patch.d7ccc25142f6@nixpkgs.nixlore.dev>
In-Reply-To: <237233@nixpkgs.nixlore.dev>
References: <237233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237233/commits/d7ccc25142f62b4c25a75ae016a1ff552cc446d4
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/elfutils/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/elfutils/default.nix b/pkgs/development/tools/misc/elfutils/default.nix
index 83a30f3e6f17..faf7496b25f9 100644
--- a/pkgs/development/tools/misc/elfutils/default.nix
+++ b/pkgs/development/tools/misc/elfutils/default.nix
@@ -41,6 +41,8 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     patchShebangs tests/*.sh
+  '' + lib.optionalString enableDebuginfod ''
+    sed -i '1i DESTDIR=$(debuginfod)' debuginfod/Makefile.in
   '' + lib.optionalString stdenv.hostPlatform.isRiscV ''
     # disable failing test:
     #
@@ -48,7 +50,10 @@ stdenv.mkDerivation rec {
     sed -i s/run-backtrace-dwarf.sh//g tests/Makefile.in
   '';
 
-  outputs = [ "bin" "dev" "out" "man" ];
+  # debuginfod goes in its own output, as it increases closure size
+  # significantly by depending on gcc. Many uses, such as libbpf
+  # (depended on by systemd), don't need debuginfod.
+  outputs = [ "bin" "dev" "out" "man" ] ++ lib.optional enableDebuginfod "debuginfod";
 
   # We need bzip2 in NativeInputs because otherwise we can't unpack the src,
   # as the host-bzip2 will be in the path.
