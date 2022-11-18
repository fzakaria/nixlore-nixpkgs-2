From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] fix splicing in overrideAttrs
Date: Fri, 18 Nov 2022 06:07:24 +0000
Message-ID: <201734.patch.6ba10ffd8096@nixpkgs.nixlore.dev>
In-Reply-To: <201734@nixpkgs.nixlore.dev>
References: <201734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201734/commits/6ba10ffd80965e75da715432179802c08c398998
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/splice.nix | 39 +++++++++++++++++++++++++++++++++++----
 1 file changed, 35 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
index ce536aa1fd2f..0c6f9d8f6146 100644
--- a/pkgs/top-level/splice.nix
+++ b/pkgs/top-level/splice.nix
@@ -44,7 +44,36 @@ let
             valueHostHost = pkgsHostHost.${name} or { };
             valueHostTarget = pkgsHostTarget.${name} or { };
             valueTargetTarget = pkgsTargetTarget.${name} or { };
-            augmentedValue = defaultValue
+
+            addEntangled = origOverrideAttrs: f0:
+              let
+                # copied from make-derivation.nix, check there for the comment.
+                f = self: super:
+                  let x = f0 super;
+                  in
+                  if builtins.isFunction x
+                  then
+                    f0 self super
+                  else x;
+              in
+              origOverrideAttrs (
+                lib.composeExtensions f (self: super: {
+                  passthru = (super.passthru or { }) // {
+                    crossDrv = super.passthru.crossDrv.overrideAttrs f;
+                    nativeDrv = super.passthru.nativeDrv.overrideAttrs f;
+                    __spliced = { } // (lib.mapAttrs (_: sDrv: sDrv.overrideAttrs f) splicingAttrs.__spliced);
+                    overrideAttrs = addEntangled self.overrideAttrs;
+                  };
+                })
+              );
+
+            entangle = pkg1: splicingAttrs: pkg1.overrideAttrs (self: super: {
+              passthru = (super.passthru or { }) // {
+                overrideAttrs = addEntangled self.overrideAttrs;
+              } // splicingAttrs;
+            });
+
+            splicingAttrs = { }
               # TODO(@Artturin): remove before release 23.05 and only have __spliced.
               // (lib.optionalAttrs (pkgsBuildHost ? ${name}) { nativeDrv = lib.warn "use ${name}.__spliced.buildHost instead of ${name}.nativeDrv" valueBuildHost; })
               // (lib.optionalAttrs (pkgsHostTarget ? ${name}) { crossDrv = lib.warn "use ${name}.__spliced.hostTarget instead of ${name}.crossDrv" valueHostTarget; })
@@ -55,10 +84,12 @@ let
                   // (lib.optionalAttrs (pkgsBuildTarget ? ${name}) { buildTarget = valueBuildTarget; })
                   // (lib.optionalAttrs (pkgsHostHost ? ${name}) { hostHost = valueHostHost; })
                   // (lib.optionalAttrs (pkgsHostTarget ? ${name}) { hostTarget = valueHostTarget; })
-                  // (lib.optionalAttrs (pkgsTargetTarget ? ${name}) {
-                  targetTarget = valueTargetTarget;
-                });
+                  // (lib.optionalAttrs (pkgsTargetTarget ? ${name}) { targetTarget = valueTargetTarget; });
             };
+            augmentedValue =
+              if (defaultValue ? overrideAttrs)
+              then entangle defaultValue splicingAttrs
+              else defaultValue // splicingAttrs;
             # Get the set of outputs of a derivation. If one derivation fails to
             # evaluate we don't want to diverge the entire splice, so we fall back
             # on {}
