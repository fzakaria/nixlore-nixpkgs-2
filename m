From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] release-cross.nix: add amjoseph as maintainer for powerpc64*, mips64*
Date: Sun, 17 Jul 2022 04:00:09 +0000
Message-ID: <181800.patch.c24b9b898091@nixpkgs.nixlore.dev>
In-Reply-To: <181800@nixpkgs.nixlore.dev>
References: <181800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181800/commits/c24b9b8980912b649e361ef89e7be29594c530eb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Nixpkgs wiki [says](https://nixos.wiki/wiki/Nixpkgs/Contributing):

> Maintainers will receive emails from Hydra when package builds enters
> a failed state.

I would like to receive those emails if the Hydra builds of the
boostrap-files for mips64el-linux or powerpc64le-linux ever fail to
build.  I figure that adding myself to the maintainers field here is
the easiest way to make that happen.
---
 pkgs/top-level/release-cross.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
index 8e951611bbc0..21a12c3973c6 100644
--- a/pkgs/top-level/release-cross.nix
+++ b/pkgs/top-level/release-cross.nix
@@ -214,9 +214,12 @@ in
   /* Cross-built bootstrap tools for every supported platform */
   bootstrapTools = let
     tools = import ../stdenv/linux/make-bootstrap-tools-cross.nix { system = "x86_64-linux"; };
-    maintainers = [ lib.maintainers.dezgeg ];
-    mkBootstrapToolsJob = drv:
+    mkBootstrapToolsJob = name: drv:
       assert lib.elem drv.system supportedSystems;
+      let maintainers = with lib.maintainers;
+            [ dezgeg ]
+            ++ lib.optionals (lib.strings.hasPrefix "mips64"    (lib.lists.elemAt name 0)) [ amjoseph ]
+            ++ lib.optionals (lib.strings.hasPrefix "powerpc64" (lib.lists.elemAt name 0)) [ amjoseph ]; in
       hydraJob' (lib.addMetaAttrs { inherit maintainers; } drv);
-  in lib.mapAttrsRecursiveCond (as: !lib.isDerivation as) (name: mkBootstrapToolsJob) tools;
+  in lib.mapAttrsRecursiveCond (as: !lib.isDerivation as) mkBootstrapToolsJob tools;
 }
