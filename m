From: "Raymond Gauthier" <jraygauthier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mingw_w64_pthreads: enable 'static' lib output
Date: Tue, 12 Oct 2021 21:29:25 +0000
Message-ID: <141414.patch.6ea34850ff78@nixpkgs.nixlore.dev>
In-Reply-To: <141414@nixpkgs.nixlore.dev>
References: <141414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141414/commits/6ea34850ff78d513d173392404694a557397e054
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This make this 'mingw_w64_pthreads' package suitable for
use when cross compiling rust code from linux to windows.
---
 pkgs/os-specific/windows/mingw-w64/pthreads.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/os-specific/windows/mingw-w64/pthreads.nix b/pkgs/os-specific/windows/mingw-w64/pthreads.nix
index bbcb028d3cbb..3b143efed1d7 100644
--- a/pkgs/os-specific/windows/mingw-w64/pthreads.nix
+++ b/pkgs/os-specific/windows/mingw-w64/pthreads.nix
@@ -4,6 +4,12 @@ stdenv.mkDerivation {
   name = "${mingw_w64.name}-pthreads";
   inherit (mingw_w64) src meta;
 
+  configureFlags = [
+    # Rustc require 'libpthread.a' when targeting 'x86_64-pc-windows-gnu'.
+    # Enabling this makes it work out of the box instead of failing.
+    "--enable-static"
+  ];
+
   preConfigure = ''
     cd mingw-w64-libraries/winpthreads
   '';
