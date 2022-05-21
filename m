From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] foremost: add -fcommon workaround
Date: Sat, 21 May 2022 09:05:09 +0000
Message-ID: <173852.patch.be02f1b12ade@nixpkgs.nixlore.dev>
In-Reply-To: <173852@nixpkgs.nixlore.dev>
References: <173852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173852/commits/be02f1b12adee732695d975251ef6fdc675fc9bf
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround build failure on -fno-common toolchains like upstream
gcc-10. Otherwise build fails as:

    ld: api.o:(.bss+0xbdba0): multiple definition of `wildcard'; main.o:(.bss+0xbd760): first defined here
---
 pkgs/tools/system/foremost/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/system/foremost/default.nix b/pkgs/tools/system/foremost/default.nix
index 24f207e95f14..1d0a2fa3188f 100644
--- a/pkgs/tools/system/foremost/default.nix
+++ b/pkgs/tools/system/foremost/default.nix
@@ -11,6 +11,11 @@ stdenv.mkDerivation rec {
 
   patches = [ ./makefile.patch ];
 
+  # -fcommon: Workaround build failure on -fno-common toolchains like upstream
+  # gcc-10. Otherwise build fails as:
+  #   ld: api.o:(.bss+0xbdba0): multiple definition of `wildcard'; main.o:(.bss+0xbd760): first defined here
+  NIX_CFLAGS_COMPILE = "-fcommon";
+
   makeFlags = [ "PREFIX=$(out)" ];
 
   enableParallelBuilding = true;
