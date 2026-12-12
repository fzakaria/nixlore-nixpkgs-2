From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] gcc-arm-embedded-15: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:44:05 +0000
Message-ID: <601276.patch.3287fd9ed025@nixpkgs.nixlore.dev>
In-Reply-To: <601276@nixpkgs.nixlore.dev>
References: <601276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601276/commits/3287fd9ed025e4c09ff4b02c854b3ee4adbf7023
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212114405.ST1FwKUmrX61g8Kj6ND6GP2IZoG9qbnkxIe1xPh_fco@z>

---
 pkgs/by-name/gc/gcc-arm-embedded-15/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/gc/gcc-arm-embedded-15/package.nix b/pkgs/by-name/gc/gcc-arm-embedded-15/package.nix
index abeb702482469..fc145e6577e4e 100644
--- a/pkgs/by-name/gc/gcc-arm-embedded-15/package.nix
+++ b/pkgs/by-name/gc/gcc-arm-embedded-15/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   ncurses6,
   libxcrypt-legacy,
   xz,
@@ -33,6 +34,12 @@ stdenv.mkDerivation (finalAttrs: {
       .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebangs of the gdb-add-index, gstack and install-tools scripts
+  buildInputs = [ bashNonInteractive ];
+
   dontConfigure = true;
   dontBuild = true;
   dontPatchELF = true;
