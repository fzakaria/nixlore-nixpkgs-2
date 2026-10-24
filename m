From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Feature Request] systemd config check
Date: Sat, 24 Oct 2026 17:46:11 +0000
Message-ID: <211048.c6387495487@nixpkgs.nixlore.dev>
In-Reply-To: <211048@nixpkgs.nixlore.dev>
References: <211048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211048#issuecomment-6387495487
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The link above was broken -- 404 -- for me, but https://git.shell.bsocat.net/infra/tree/nixpkgs/patch/nixos-systemd-0001-optional-build-time-systemd-verify.patch?id=d608faafe514db7275ab1b31d454de5117c739f4 works.

I've also copied the file contents below in case the link breaks or doesn't work for anyone else. I haven't performed any reformatting; the nested diff is what's in the upstream repository. ~Note this is from [a repository with a GNU Affero General Public License v3](https://git.shell.bsocat.net/infra/tree/COPYING?id=d608faafe514db7275ab1b31d454de5117c739f4), so wouldn't be appropriate for pulling into Nixpkgs without being relicensed by the author and/or being fully reimplemented.~ **Edit:** as below, the author has released the patch into the public domain for anyone who wants to use it / pull it into Nixpkgs / upstream it to systemd.

Patch
```diff
From 3d54d6b17c152af709936e4a861b7a9a4a8225f8 Mon Sep 17 00:00:00 2001
From: benaryorg <binary@benary.org>
Date: Fri, 16 May 2025 17:11:50 +0000
Subject: [PATCH] nixos/systemd: optional build-time systemd verify

By running `systemd-analyze verify` the build can try to validate at build-time whether the system will be functioning at run-time.
Among other issues this can catch dependency cycles in the generated systemd units.

Signed-off-by: benaryorg <binary@benary.org>
---
 nixos/lib/systemd-analyze-sandbox.patch      | 38 ++++++++++++++++++++
 nixos/lib/systemd-lib.nix                    | 19 ++++++++++
 nixos/modules/system/boot/systemd.nix        | 10 ++++++
 nixos/modules/system/boot/systemd/initrd.nix | 11 ++++++
 4 files changed, 78 insertions(+)
 create mode 100644 nixos/lib/systemd-analyze-sandbox.patch

diff --git a/nixos/lib/systemd-analyze-sandbox.patch b/nixos/lib/systemd-analyze-sandbox.patch
new file mode 100644
index 000000000000..02a408322df8
--- /dev/null
+++ b/nixos/lib/systemd-analyze-sandbox.patch
@@ -0,0 +1,38 @@
+From 02655b7a49b1820ebf8ada96398cc98181ec7af7 Mon Sep 17 00:00:00 2001
+From: benaryorg <binary@benary.org>
+Date: Sat, 17 May 2025 01:26:12 +0000
+Subject: [PATCH] analyze: redirect runtime directory to tmp
+
+By redirecting to runtime directory to a temporary directory the tool is able to run in a build process/sandbox which may not have access to */run*.
+
+Signed-off-by: benaryorg <binary@benary.org>
+---
+ src/analyze/analyze-verify-util.c | 5 +++++
+ 1 file changed, 5 insertions(+)
+
+diff --git a/src/analyze/analyze-verify-util.c b/src/analyze/analyze-verify-util.c
+index 40952531d7..b9fd2be255 100644
+--- a/src/analyze/analyze-verify-util.c
++++ b/src/analyze/analyze-verify-util.c
+@@ -15,6 +15,7 @@
+ #include "manager.h"
+ #include "pager.h"
+ #include "path-util.h"
++#include "sd-path.h"
+ #include "set.h"
+ #include "string-table.h"
+ #include "string-util.h"
+@@ -311,6 +312,10 @@ int verify_units(
+         if (r < 0)
+                 return log_error_errno(r, "Failed to initialize manager: %m");
+ 
++        r = sd_path_lookup(SD_PATH_TEMPORARY, NULL, &m->prefix[EXEC_DIRECTORY_RUNTIME]);
++        if (r < 0)
++                return log_error_errno(r, "Failed to use temporary directory as runtime directory: %m");
++
+         log_debug("Starting manager...");
+ 
+         r = manager_startup(m, /* serialization= */ NULL, /* fds= */ NULL, root);
+-- 
+2.50.1
+
diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
index 2d5dbdfcbf36..40f8c574e355 100644
--- a/nixos/lib/systemd-lib.nix
+++ b/nixos/lib/systemd-lib.nix
@@ -59,6 +59,7 @@ let
   cfg = config.systemd;
   lndir = "${pkgs.buildPackages.xorg.lndir}/bin/lndir";
   systemd = cfg.package;
+  patchedSystemd = systemd.overrideAttrs ({ patches, ... }: { patches = patches ++ [ ./systemd-analyze-sandbox.patch ]; });
 in
 rec {
 
@@ -361,6 +362,8 @@ rec {
   generateUnits =
     {
       allowCollisions ? true,
+      # this requires namespacing to work in the build environment!
+      verify ? false,
       type,
       units,
       upstreamUnits,
@@ -536,6 +539,22 @@ rec {
           ln -s ${cfg.ctrlAltDelUnit} $out/ctrl-alt-del.target
 
           ln -s ../remote-fs.target $out/multi-user.target.wants/
+
+          ${optionalString verify ''
+            # there are errors if systemd-analyze does not produce output
+            # this includes dependency cycle information (Job $job/start deleted to break ordering cycle starting with $y/start)
+            ${patchedSystemd}/bin/systemd-analyze verify \
+                --no-pager --man=no --recursive-errors=yes \
+                $out/default.target \
+              2>&1 \
+              | if grep ^.; then
+                printf '%s\n' "" \
+                  'Failed to verify systemd configuration.' \
+                  'You can disable this check using `systemd.verifyDefaultTarget`.' \
+                  >&2
+                exit 1
+              fi
+          ''}
         ''}
       ''; # */
 
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index c7e81bb44335..3e7fd4a9ca32 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -263,6 +263,15 @@ in
       '';
     };
 
+    verifyDefaultTarget = lib.mkEnableOption "" // {
+      description = ''
+        Whether to run `systemd-analyze verify` on *default.target*.
+        Enabling this will fail the build if the default target contains circular dependencies or similar errors.
+
+        This requires namespaces to work in the Nix build environment.
+      '';
+    };
+
     units = mkOption {
       description = "Definition of systemd units; see {manpage}`systemd.unit(5)`.";
       default = { };
@@ -598,6 +607,7 @@ in
       {
         "systemd/system".source = generateUnits {
           type = "system";
+          verify = cfg.verifyDefaultTarget;
           units = enabledUnits;
           upstreamUnits = enabledUpstreamSystemUnits;
           upstreamWants = upstreamSystemWants;
diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index 04c814b7ec6e..d91812ca966c 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -95,6 +95,7 @@ let
 
   stage1Units = generateUnits {
     type = "initrd";
+    verify = cfg.verifyDefaultTarget;
     units = enabledUnits;
     upstreamUnits = enabledUpstreamUnits;
     inherit upstreamWants;
@@ -160,6 +161,16 @@ in
       '';
     };
 
+    verifyDefaultTarget = lib.mkOption {
+      type = lib.types.bool;
+      default = config.systemd.verifyDefaultTarget;
+      defaultText = lib.literalExpression "config.systemd.verifyDefaultTarget";
+      description = ''
+        Whether to run `systemd-analyze verify` on *default.target*.
+        Enabling this will fail the build if the default target contains circular dependencies or similar errors.
+      '';
+    };
+
     package = lib.mkOption {
       type = lib.types.package;
       default = config.systemd.package;
-- 
2.50.1
```
