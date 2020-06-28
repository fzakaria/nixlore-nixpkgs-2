From: "Neil Mayhew" <neil_mayhew@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] file-rename: Fix an incorrect platform test that misidentifies Darwin as Windows
Date: Sun, 28 Jun 2020 00:03:06 +0000
Message-ID: <91699.patch.1d0a930d2747@nixpkgs.nixlore.dev>
In-Reply-To: <91699@nixpkgs.nixlore.dev>
References: <91699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91699/commits/1d0a930d27477fc396eea709736fcfdfe0b317d5
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes the script to be installed as `file-rename` instead of `rename` like
it is on other Unix systems. This in turn causes `wrapProgram` to fail when
building because it expects the wrapped program to be called `rename`.
---
 pkgs/tools/filesystems/file-rename/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/filesystems/file-rename/default.nix b/pkgs/tools/filesystems/file-rename/default.nix
index f9b6a941f68f..588295f77912 100644
--- a/pkgs/tools/filesystems/file-rename/default.nix
+++ b/pkgs/tools/filesystems/file-rename/default.nix
@@ -11,6 +11,12 @@ perlPackages.buildPerlPackage {
 
   nativeBuildInputs = [ makeWrapper ];
 
+  # Fix an incorrect platform test that misidentifies Darwin as Windows
+  postPatch = ''
+    substituteInPlace Makefile.PL \
+      --replace '/win/i' '/MSWin32/'
+  '';
+
   postInstall = ''
     wrapProgram $out/bin/rename \
       --prefix PERL5LIB : $out/${perlPackages.perl.libPrefix}
