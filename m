From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] stdenv: disable allowedRequisites for now
Date: Sat, 28 Nov 2020 14:47:03 +0000
Message-ID: <105233.patch.e1849bb1e449@nixpkgs.nixlore.dev>
In-Reply-To: <105233@nixpkgs.nixlore.dev>
References: <105233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105233/commits/e1849bb1e449f4259990b584bf82b68bcf73bb2b
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/linux/default.nix | 36 +++++++++++++++++------------------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index 6d6bca870bf9..d90a0a1ce993 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -374,24 +374,24 @@ in
       };
 
       # Mainly avoid reference to bootstrap tools
-      allowedRequisites = with prevStage; with lib;
-        # Simple executable tools
-        concatMap (p: [ (getBin p) (getLib p) ]) [
-            gzip bzip2 xz bash binutils.bintools coreutils diffutils findutils
-            gawk gnumake gnused gnutar gnugrep gnupatch patchelf ed
-          ]
-        # Library dependencies
-        ++ map getLib (
-            [ attr acl zlib pcre libidn2 libunistring ]
-            ++ lib.optional (gawk.libsigsegv != null) gawk.libsigsegv
-          )
-        # More complicated cases
-        ++ (map (x: getOutput x (getLibc prevStage)) [ "out" "dev" "bin" ] )
-        ++  [ /*propagated from .dev*/ linuxHeaders
-            binutils gcc gcc.cc gcc.cc.lib gcc.expand-response-params
-          ]
-          ++ lib.optionals (!localSystem.isx86 || localSystem.libc == "musl")
-            [ prevStage.updateAutotoolsGnuConfigScriptsHook prevStage.gnu-config ];
+      # allowedRequisites = with prevStage; with lib;
+      #   # Simple executable tools
+      #   concatMap (p: [ (getBin p) (getLib p) ]) [
+      #       gzip bzip2 xz bash binutils.bintools coreutils diffutils findutils
+      #       gawk gnumake gnused gnutar gnugrep gnupatch patchelf ed
+      #     ]
+      #   # Library dependencies
+      #   ++ map getLib (
+      #       [ attr acl zlib pcre libidn2 libunistring ]
+      #       ++ lib.optional (gawk.libsigsegv != null) gawk.libsigsegv
+      #     )
+      #   # More complicated cases
+      #   ++ (map (x: getOutput x (getLibc prevStage)) [ "out" "dev" "bin" ] )
+      #   ++  [ /*propagated from .dev*/ linuxHeaders
+      #       binutils gcc gcc.cc gcc.cc.lib gcc.expand-response-params
+      #     ]
+      #     ++ lib.optionals (!localSystem.isx86 || localSystem.libc == "musl")
+      #       [ prevStage.updateAutotoolsGnuConfigScriptsHook prevStage.gnu-config ];
 
       overrides = self: super: {
         inherit (prevStage)
