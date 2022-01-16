From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] medusa: unstable-2018-12-16 -> unstable-2021-01-03
Date: Sun, 16 Jan 2022 11:44:17 +0000
Message-ID: <155206.patch.a94aa9d2048e@nixpkgs.nixlore.dev>
In-Reply-To: <155206@nixpkgs.nixlore.dev>
References: <155206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155206/commits/a94aa9d2048e6a487d5642ef57f0933508113ef6
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Among other things fixes build against -fno-common toolchains
like clang-12:

    $ nix build --impure --expr 'with import ./.{}; medusa.override { stdenv = clang12Stdenv; }' -L
    ...
    medusa-unstable> ld: ../medusa-trace.o:/build/source/src/modsrc/../../src/medusa.h:67:
      multiple definition of `ptmFileMutex'; cvs.o:/build/source/src/modsrc/./../medusa.h:67: first defined here
---
 pkgs/tools/security/medusa/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/medusa/default.nix b/pkgs/tools/security/medusa/default.nix
index 43a30aad8255..d004c595539f 100644
--- a/pkgs/tools/security/medusa/default.nix
+++ b/pkgs/tools/security/medusa/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "medusa-unstable";
-  version = "2018-12-16";
+  version = "2021-01-03";
 
   src = fetchFromGitHub {
     owner = "jmk-foofus";
     repo = "medusa";
-    rev = "292193b3995444aede53ff873899640b08129fc7";
-    sha256 = "0njlz4fqa0165wdmd5y8lfnafayf3c4la0r8pf3hixkdwsss1509";
+    rev = "bdaa2dda92ad3681387a60cc41d3bd9f077360a1";
+    sha256 = "1l90p4h5y1qqr2j2qwwr40k38sp79jrbffnl9m3ca2p1qd3mnn12";
   };
 
   outputs = [ "out" "man" ];
