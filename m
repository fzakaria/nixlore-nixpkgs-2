From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nuweb: add -fcommon workaround
Date: Sun, 22 May 2022 16:45:47 +0000
Message-ID: <174020.patch.6cd8386d1d66@nixpkgs.nixlore.dev>
In-Reply-To: <174020@nixpkgs.nixlore.dev>
References: <174020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174020/commits/6cd8386d1d66834188b625cb820a506071150fe2
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround build failure on -fno-common toolchains like upstream
gcc-10. Otherwise build fails as:

    ld: global.o:/build/nuweb-1.60/global.h:91: multiple definition of
      `current_sector'; main.o:/build/nuweb-1.60/global.h:91: first defined here
---
 .../tools/literate-programming/nuweb/default.nix           | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/tools/literate-programming/nuweb/default.nix b/pkgs/development/tools/literate-programming/nuweb/default.nix
index 37deaacb216c..72dc1ba21865 100644
--- a/pkgs/development/tools/literate-programming/nuweb/default.nix
+++ b/pkgs/development/tools/literate-programming/nuweb/default.nix
@@ -15,6 +15,13 @@ stdenv.mkDerivation rec {
   patchPhase = ''
     sed -ie 's|nuweb -r|./nuweb -r|' Makefile
   '';
+
+  # Workaround build failure on -fno-common toolchains like upstream
+  # gcc-10. Otherwise build fails as:
+  #   ld: global.o:/build/nuweb-1.60/global.h:91: multiple definition of
+  #     `current_sector'; main.o:/build/nuweb-1.60/global.h:91: first defined here
+  NIX_CFLAGS_COMPILE = "-fcommon";
+
   buildPhase = ''
     make nuweb
     make nuweb.pdf nuwebdoc.pdf all
