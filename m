From: "Tom Hunger" <tehunger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Patch glibc to look in /etc/zoneinfo in addition to the configured TZDIR
Date: Tue, 12 Oct 2021 19:03:22 +0000
Message-ID: <141398.patch.acf339685748@nixpkgs.nixlore.dev>
In-Reply-To: <141398@nixpkgs.nixlore.dev>
References: <141398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141398/commits/acf339685748a056adbcd065bad5d1940f7261c8
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/systemd.nix                       | 16 ++++++++++
 .../libraries/glibc/check-etc-zoneinfo.patch  | 30 +++++++++++++++++++
 pkgs/development/libraries/glibc/common.nix   |  3 ++
 3 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/libraries/glibc/check-etc-zoneinfo.patch

diff --git a/nixos/tests/systemd.nix b/nixos/tests/systemd.nix
index e0685f53a945..8a771e65d3a4 100644
--- a/nixos/tests/systemd.nix
+++ b/nixos/tests/systemd.nix
@@ -54,6 +54,15 @@ import ./make-test-python.nix ({ pkgs, ... }: {
       '';
     };
 
+   systemd.services.oncalendar-test = {
+      description = "calendar test";
+      serviceConfig.Type = "oneshot";
+      wantedBy = [ "default.target" ];
+      # Japan does not have DST which makes the test a little bit simpler
+      startAt = "Wed 10:00 Asia/Tokyo";
+      script = "touch $HOME/nothing";
+    };
+
     systemd.watchdog = {
       device = "/dev/watchdog";
       runtimeTime = "30s";
@@ -70,6 +79,13 @@ import ./make-test-python.nix ({ pkgs, ... }: {
     # wait for user services
     machine.wait_for_unit("default.target", "alice")
 
+    # Regression test for https://github.com/NixOS/nixpkgs/issues/105049
+    with subtest("systemd reads timezone database in /etc/zoneinfo"):
+        list_timers = machine.succeed("systemctl list-timers | cat")
+        assert re.search(
+            "^Wed ....-..-.. 01:00:00 UTC.*oncalendar-test.timer\s+oncalendar-test.service$",
+            list_timers, re.M)
+
     # Regression test for https://github.com/NixOS/nixpkgs/issues/35415
     with subtest("configuration files are recognized by systemd"):
         machine.succeed("test -e /system_conf_read")
diff --git a/pkgs/development/libraries/glibc/check-etc-zoneinfo.patch b/pkgs/development/libraries/glibc/check-etc-zoneinfo.patch
new file mode 100644
index 000000000000..11666b24396b
--- /dev/null
+++ b/pkgs/development/libraries/glibc/check-etc-zoneinfo.patch
@@ -0,0 +1,30 @@
+diff --git a/time/tzfile.c b/time/tzfile.c
+index 040a5e34..9533f66f 100644
+--- a/time/tzfile.c
++++ b/time/tzfile.c
+@@ -16,6 +16,7 @@
+    <https://www.gnu.org/licenses/>.  */
+ 
+ #include <assert.h>
++#include <errno.h>
+ #include <limits.h>
+ #include <stdio.h>
+ #include <stdio_ext.h>
+@@ -146,6 +147,17 @@ __tzfile_read (const char *file, size_t extra, char **extrap)
+ 	tzdir = default_tzdir;
+       if (__asprintf (&new, "%s/%s", tzdir, file) == -1)
+ 	goto ret_free_transitions;
++
++      // nixos specific adjustment - also check /etc/zoneinfo, but only when tzdir
++      // equals TZDIR (the default). In all other cases the user has asked
++      // for some other path and we can't default to /etc/zoneinfo.
++      if (memcmp (tzdir, TZDIR, sizeof TZDIR) == 0) {
++        struct stat64 st;
++        if (__stat64 (new, &st) == ENOENT) {
++          if (__asprintf (&new, "/etc/zoneinfo/%s", file) == -1)
++            goto ret_free_transitions;
++        }
++      }
+       file = new;
+     }
+ 
diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index fe8fd6d80c6d..71df856ca129 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -72,6 +72,9 @@ stdenv.mkDerivation ({
       /* Allow NixOS and Nix to handle the locale-archive. */
       ./nix-locale-archive.patch
 
+      /* Check /etc/zoneinfo, see https://github.com/NixOS/nixpkgs/issues/105049 */
+      ./check-etc-zoneinfo.patch
+
       /* Don't use /etc/ld.so.cache, for non-NixOS systems.  */
       ./dont-use-system-ld-so-cache.patch
 
