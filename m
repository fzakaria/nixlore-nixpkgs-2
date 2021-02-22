From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] qemu: fix localstatedir at buildtime
Date: Mon, 22 Feb 2021 17:39:34 +0000
Message-ID: <114017.patch.07ac4fa10f3e@nixpkgs.nixlore.dev>
In-Reply-To: <114017@nixpkgs.nixlore.dev>
References: <114017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114017/commits/07ac4fa10f3e2d9214016f28083d68af499c8da8
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/qemu/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index dd1a2da01711..a1cc500169a9 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -101,6 +101,9 @@ stdenv.mkDerivation rec {
       sha256 = "0wk0rrcqywhrw9hygy6ap0lfg314m9z1wr2hn8338r5gfcw75mav";
     })
   ];
+  postPatch = ''
+    sed -i 's=#define QGA_STATE_RELATIVE_DIR  ".*"=#define QGA_STATE_RELATIVE_DIR  ""=g' qga/main.c
+  '';
 
   hardeningDisable = [ "stackprotector" ];
 
@@ -159,6 +162,9 @@ stdenv.mkDerivation rec {
     done
   '';
   preBuild = "cd build";
+  postConfigure = ''
+    sed -i 's=#define CONFIG_QEMU_LOCALSTATEDIR ".*"=#define CONFIG_QEMU_LOCALSTATEDIR "/run"=g' build/config-host.h
+  '';
 
   # Add a ‘qemu-kvm’ wrapper for compatibility/convenience.
   postInstall = ''
