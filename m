From: "Patryk Sondej" <patryk.sondej@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pwndbg: 2022.12.19 -> 2023.07.17
Date: Sun, 19 Mar 2023 17:10:30 +0000
Message-ID: <222046.patch.2af84e4c17fe@nixpkgs.nixlore.dev>
In-Reply-To: <222046@nixpkgs.nixlore.dev>
References: <222046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222046/commits/2af84e4c17fedaf8592c2810fb5000630c7d7f31
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/misc/pwndbg/default.nix | 20 +++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/misc/pwndbg/default.nix b/pkgs/development/tools/misc/pwndbg/default.nix
index d80fa230c8a4..ebeed64add1f 100644
--- a/pkgs/development/tools/misc/pwndbg/default.nix
+++ b/pkgs/development/tools/misc/pwndbg/default.nix
@@ -7,9 +7,8 @@
 }:
 
 let
-  pythonPath = with python3.pkgs; makePythonPath [
+  venv = python3.withPackages (p: with p; [
     capstone
-    future
     psutil
     pwntools
     pycparser
@@ -17,7 +16,11 @@ let
     pygments
     unicorn
     rpyc
-  ];
+    tabulate
+    requests
+    types-requests
+    typing-extensions
+  ]);
   binPath = lib.makeBinPath ([
     python3.pkgs.pwntools   # ref: https://github.com/pwndbg/pwndbg/blob/2022.12.19/pwndbg/wrappers/checksec.py#L8
   ] ++ lib.optionals stdenv.isLinux [
@@ -27,14 +30,14 @@ let
 
 in stdenv.mkDerivation rec {
   pname = "pwndbg";
-  version = "2022.12.19";
+  version = "2023.07.17";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "pwndbg";
     repo = "pwndbg";
     rev = version;
-    sha256 = "sha256-pyY2bMasd6GaJZZjLF48SvkKUBw3XfVa0g3Q0LiEi4k=";
+    sha256 = "sha256-HElzkHv94tEVq1mUeNo75Ja7yMaup2CIh96nWivkkjg=";
     fetchSubmodules = true;
   };
 
@@ -44,10 +47,15 @@ in stdenv.mkDerivation rec {
     mkdir -p $out/share/pwndbg
     cp -r *.py pwndbg gdb-pt-dump $out/share/pwndbg
     chmod +x $out/share/pwndbg/gdbinit.py
+    ln -s ${venv} $out/share/pwndbg/.venv
+
+    # TODO: remove after capstone>=5 in nixpkgs
+    sed -i 's@CS_ARCH_RISCV@99999@g' $out/share/pwndbg/pwndbg/disasm/__init__.py
+
     makeWrapper ${gdb}/bin/gdb $out/bin/pwndbg \
       --add-flags "-q -x $out/share/pwndbg/gdbinit.py" \
       --prefix PATH : ${binPath} \
-      --set NIX_PYTHONPATH ${pythonPath}
+      --set-default LC_CTYPE "C.UTF-8"
   '';
 
   meta = with lib; {
