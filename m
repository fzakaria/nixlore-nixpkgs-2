From: "Daniel Goertzen" <daniel.goertzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-kernels/linuxConfig: add miniconfig support
Date: Thu, 02 Mar 2023 16:05:17 +0000
Message-ID: <219196.patch.8813b3bc70f8@nixpkgs.nixlore.dev>
In-Reply-To: <219196@nixpkgs.nixlore.dev>
References: <219196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219196/commits/8813b3bc70f8689e411eac078b76b7213fd9753e
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"miniconfig" support as per https://docs.kernel.org/kbuild/kconfig.html
---
 pkgs/top-level/linux-kernels.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index a700297a9c97..1f4f97a95915 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -859,7 +859,17 @@ in
       version ? (builtins.parseDrvName src.name).version,
       makeTarget ? "defconfig",
       name ? "kernel.config",
+      miniconfig ? null, # ref https://docs.kernel.org/kbuild/kconfig.html
     }:
+    assert
+      (miniconfig != null)
+      -> builtins.elem makeTarget [
+        "allyesconfig"
+        "allmodconfig"
+        "allnoconfig"
+        "alldefconfig"
+        "randconfig"
+      ];
     stdenvNoCC.mkDerivation {
       inherit name src;
       depsBuildBuild =
@@ -877,6 +887,7 @@ in
         make \
           ARCH=${stdenv.hostPlatform.linuxArch} \
           HOSTCC=${buildPackages.stdenv.cc.targetPrefix}gcc \
+          ${lib.optionalString (miniconfig != null) "KCONFIG_ALLCONFIG=${miniconfig}"} \
           ${makeTarget}
       '';
       installPhase = ''
