From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/37] diffoscope: add non-Python dependencies to PATH
Date: Tue, 03 Nov 2020 11:05:32 +0000
Message-ID: <102613.patch.1076686bf679@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613/commits/1076686bf679e3de01ca375078f76bc0163331c1
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`wrapPython` will already extend PATH with the bin/ of each Python
dependency. We should do the same for non-Python dependencies.
---
 pkgs/tools/misc/diffoscope/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/tools/misc/diffoscope/default.nix b/pkgs/tools/misc/diffoscope/default.nix
index c710374c9e21..dfddde5264db 100644
--- a/pkgs/tools/misc/diffoscope/default.nix
+++ b/pkgs/tools/misc/diffoscope/default.nix
@@ -44,6 +44,8 @@ python3Packages.buildPythonApplication rec {
   # To help figuring out what's missing from the list, run: ./pkgs/tools/misc/diffoscope/list-missing-tools.sh
   #
   # Still missing these tools: docx2txt dumppdf dumpxsb enjarify lipo ocamlobjinfo oggDump otool procyon
+  #
+  # TODO: remove non-Python run-time dependencies. Note having them here does not hurt.
   requiredPythonModules = [
       binutils-unwrapped bzip2 colordiff coreutils cpio db diffutils
       dtc e2fsprogs file findutils fontforge-fonttools gettext gnutar gzip
@@ -62,6 +64,12 @@ python3Packages.buildPythonApplication rec {
 
   checkInputs = with python3Packages; [ pytest ] ++ requiredPythonModules;
 
+  makeWrapperArgs = [
+    # Extend PATH with non-Python run-time dependencies.
+    # TODO remove Python run-time dependencies.
+    "--prefix PATH : ${stdenv.lib.makeBinPath requiredPythonModules }"
+  ];
+
   postInstall = ''
     make -C doc
     mkdir -p $out/share/man/man1
