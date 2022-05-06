From: "Artur Cygan" <arczicygan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pwndbg: add glibc debug symbols to debug dirs
Date: Fri, 06 May 2022 20:10:31 +0000
Message-ID: <171856.patch.d63dfd80c387@nixpkgs.nixlore.dev>
In-Reply-To: <171856@nixpkgs.nixlore.dev>
References: <171856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171856/commits/d63dfd80c387898c036b7e77e79957d93524a186
X-GitHub-Login: arcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/pwndbg/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/pwndbg/default.nix b/pkgs/development/tools/misc/pwndbg/default.nix
index add0c7a5809c..1132961d58f9 100644
--- a/pkgs/development/tools/misc/pwndbg/default.nix
+++ b/pkgs/development/tools/misc/pwndbg/default.nix
@@ -4,6 +4,7 @@
 , fetchFromGitHub
 , makeWrapper
 , gdb
+, glibc # for debug symbols that pwndbg uses for heap commands
 }:
 
 let
@@ -40,7 +41,8 @@ in stdenv.mkDerivation rec {
     chmod +x $out/share/pwndbg/gdbinit.py
     makeWrapper ${gdb}/bin/gdb $out/bin/pwndbg \
       --add-flags "-q -x $out/share/pwndbg/gdbinit.py" \
-      --set NIX_PYTHONPATH ${pythonPath}
+      --set NIX_PYTHONPATH ${pythonPath} \
+      --prefix NIX_DEBUG_INFO_DIRS : ${glibc.debug}/lib/debug
   '';
 
   meta = with lib; {
