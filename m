From: "Lily Foster" <lily@lily.flowers>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-shutdown: use prebuilt shutdown ramfs derivation
Date: Fri, 17 Feb 2023 20:36:41 +0000
Message-ID: <216866.patch.03dcc0d7936d@nixpkgs.nixlore.dev>
In-Reply-To: <216866@nixpkgs.nixlore.dev>
References: <216866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216866/commits/03dcc0d7936d9d1ccbe2967ff1a3529c6ac35cd4
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the shutdown ramfs to be built alongside the system config
rather than be built on-the-fly at shutdown. See discussion starting at
https://github.com/NixOS/nixpkgs/pull/185085#issuecomment-1368503199 for
details on motivation, but basically there's not much reason to only do
this at shutdown (even if it's quick to run), dracut does not do this,
and it requires building a cross rustc toolchain for make-initrd-ng even
if no other Rust programs exist on the target image just to run the one
script.

This change technically could be breaking, but only if the user manually
made a unit that dependend on `generate-shutdown-ramfs.service`, which
doesn't seem like a use-case that would give someone any benefit anyway
with the options available in the module. I can change the service name
back to `generate` if someone feels otherwise that this will be a real
problem.

I opted not to unpack the booted initrd image for shutdown because
unpacking it is a hard problem, and that would ignore the options
already available in this module (and are already used at least by the
ZFS module and some people's configs).

It would be nice if we could try to use the same systemd version and
other software versions that we booted with (just to ensure no issues),
but that would involve modifying system top-level build and loading from
something like `/run/booted-system/shutdownramfs`, which would on the
whole be more complicated than the potential benefit I feel it would
give.
---
 .../modules/system/boot/systemd/shutdown.nix  | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/shutdown.nix b/nixos/modules/system/boot/systemd/shutdown.nix
index b4b750fa9aaf..e2c4fac235af 100644
--- a/nixos/modules/system/boot/systemd/shutdown.nix
+++ b/nixos/modules/system/boot/systemd/shutdown.nix
@@ -2,10 +2,19 @@
 
   cfg = config.systemd.shutdownRamfs;
 
-  ramfsContents = let
+  shutdownRamfsContents = let
     storePaths = map (p: "${p}\n") cfg.storePaths;
     contents = lib.mapAttrsToList (_: v: "${v.source}\n${v.target}") (lib.filterAttrs (_: v: v.enable) cfg.contents);
-  in pkgs.writeText "shutdown-ramfs-contents" (lib.concatStringsSep "\n" (storePaths ++ contents));
+  in lib.concatStringsSep "\n" (storePaths ++ contents);
+
+  shutdownRamfs = pkgs.runCommand "shutdown-ramfs" {
+    nativeBuildInputs = [ pkgs.makeInitrdNGTool ];
+    passAsFile = [ "contents" ];
+    contents = shutdownRamfsContents;
+  } ''
+    mkdir $out
+    make-initrd-ng "$contentsPath" $out
+  '';
 
 in {
   options.systemd.shutdownRamfs = {
@@ -39,8 +48,8 @@ in {
       type = "tmpfs";
     }];
 
-    systemd.services.generate-shutdown-ramfs = {
-      description = "Generate shutdown ramfs";
+    systemd.services.load-shutdown-ramfs = {
+      description = "Load shutdown ramfs";
       wantedBy = [ "shutdown.target" ];
       before = [ "shutdown.target" ];
       unitConfig = {
@@ -55,7 +64,7 @@ in {
         Type = "oneshot";
         ProtectSystem = "strict";
         ReadWritePaths = "/run/initramfs";
-        ExecStart = "${pkgs.makeInitrdNGTool}/bin/make-initrd-ng ${ramfsContents} /run/initramfs";
+        ExecStart = "${pkgs.coreutils}/bin/cp -Ta ${shutdownRamfs} /run/initramfs";
       };
     };
   };
