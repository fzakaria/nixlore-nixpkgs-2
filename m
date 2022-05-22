From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paml: add -fcommon workaround
Date: Sun, 22 May 2022 19:23:46 +0000
Message-ID: <174036.patch.8cba3775d82f@nixpkgs.nixlore.dev>
In-Reply-To: <174036@nixpkgs.nixlore.dev>
References: <174036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174036/commits/8cba3775d82fe224b7b379a1913369d49ffedc44
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround build failure on -fno-common toolchains like upstream
gcc-10. Otherwise build fails as:

    ld: /build/ccKomtcd.o:(.bss+0x4544): multiple definition of `SeqTypes';
      /build/ccx7EsgU.o:(.bss+0x2a0dfdc): first defined here
---
 pkgs/applications/science/biology/paml/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/science/biology/paml/default.nix b/pkgs/applications/science/biology/paml/default.nix
index d288edca9330..66ba244cacd6 100644
--- a/pkgs/applications/science/biology/paml/default.nix
+++ b/pkgs/applications/science/biology/paml/default.nix
@@ -8,6 +8,12 @@ stdenv.mkDerivation rec {
     sha256 = "0qflf3i27x6jwks3c6q560m1q8r043ja96syah145113iz5wdalp";
   };
 
+  # Workaround build failure on -fno-common toolchains like upstream
+  # gcc-10. Otherwise build fails as:
+  #   ld: /build/ccKomtcd.o:(.bss+0x4544): multiple definition of `SeqTypes';
+  #     /build/ccx7EsgU.o:(.bss+0x2a0dfdc): first defined here
+  NIX_CFLAGS_COMPILE = "-fcommon";
+
   preBuild = ''
     cd ./src/
   '';
