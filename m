From: "Emily Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/35] minimal-bootstrap.mes: inline config.h
Date: Mon, 24 Apr 2023 05:08:10 +0000
Message-ID: <227914.patch.8950041e2ba8@nixpkgs.nixlore.dev>
In-Reply-To: <227914@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914/commits/8950041e2ba85960594a82b67b6cfb15c3a3a500
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/minimal-bootstrap/mes/config.h    | 2 --
 pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix | 8 ++++++--
 2 files changed, 6 insertions(+), 4 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/minimal-bootstrap/mes/config.h

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/mes/config.h b/pkgs/os-specific/linux/minimal-bootstrap/mes/config.h
deleted file mode 100644
index 6501827d12ce..000000000000
--- a/pkgs/os-specific/linux/minimal-bootstrap/mes/config.h
+++ /dev/null
@@ -1,2 +0,0 @@
-#undef SYSTEM_LIBC
-#define MES_VERSION "@VERSION@"
\ No newline at end of file
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix
index d40014b8f70e..d2aabba2736c 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix
@@ -27,6 +27,11 @@ let
     url = "mirror://savannah/nyacc/nyacc-${nyaccVersion}.tar.gz";
     sha256 = "065ksalfllbdrzl12dz9d9dcxrv97wqxblslngsc6kajvnvlyvpk";
   }) + "/nyacc-${nyaccVersion}";
+
+  config_h = builtins.toFile "config.h" ''
+    #undef SYSTEM_LIBC
+    #define MES_VERSION "${version}"
+  '';
 in
 (runCommand "mes-${version}" {
   pname = "mes";
@@ -50,8 +55,7 @@ in
 
   cd ''${MES_PREFIX}
 
-  cp ${./config.h} include/mes/config.h
-  replace --file include/mes/config.h --output include/mes/config.h --match-on @VERSION@ --replace-with ${version}
+  cp ${config_h} include/mes/config.h
 
   mkdir include/arch
   cp include/linux/x86/syscall.h include/arch/syscall.h
