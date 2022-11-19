From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] borgbackup: Don't error out on changes files warning
Date: Sat, 19 Nov 2022 14:31:30 +0000
Message-ID: <201912.patch.918a5070954e@nixpkgs.nixlore.dev>
In-Reply-To: <201912@nixpkgs.nixlore.dev>
References: <201912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201912/commits/918a5070954e47f052fbcdea84547ecb67187fb2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a backup includes files that change relatively often, like a
maildir or a journal, the chance that it will come across a file that
changed during the backup. Ideally that would not be the case and it can
and should be worked around e.g. by using snapshots.

Now when people find themselves in such a pickle they will notice their
borgbackup systemd unit will often reach a failed state. This is
problematic because it makes users that monitor on failed units enter a
numb state, because of spurious failures, which will ultimately make you
miss more serious ones.

This is very much a band-aid and we should ideally follow-up on cleaner
solutions outlined in #177733.
---
 .../from_md/release-notes/rl-2211.section.xml |  8 +++++++
 .../manual/release-notes/rl-2211.section.md   |  2 ++
 pkgs/tools/backup/borgbackup/default.nix      |  6 ++++++
 .../dont-error-on-changed-files.patch         | 21 +++++++++++++++++++
 4 files changed, 37 insertions(+)
 create mode 100644 pkgs/tools/backup/borgbackup/dont-error-on-changed-files.patch

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
index 1b6e9a0f7f35..91ffe9539fce 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
@@ -1060,6 +1060,14 @@ services.github-runner.serviceOverrides.SupplementaryGroups = [
           and have been aliased to their generic attribute.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          The <literal>borgbackup</literal> package was patched not to
+          exit with an error, when files changed during the backup.
+          Instead it will just emit a warning, when such an issue is
+          encountered.
+        </para>
+      </listitem>
       <listitem>
         <para>
           The <literal>xplr</literal> package has been updated from
diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
index dab7d3723e30..6892e35ef904 100644
--- a/nixos/doc/manual/release-notes/rl-2211.section.md
+++ b/nixos/doc/manual/release-notes/rl-2211.section.md
@@ -334,6 +334,8 @@ Available as [services.patroni](options.html#opt-services.patroni.enable).
 
 - `firefox`, `thunderbird` and `librewolf` come with enabled Wayland support by default. The `firefox-wayland`, `firefox-esr-wayland`, `thunderbird-wayland` and `librewolf-wayland` attributes are obsolete and have been aliased to their generic attribute.
 
+- The `borgbackup` package was patched not to exit with an error, when files changed during the backup. Instead it will just emit a warning, when such an issue is encountered.
+
 - The `xplr` package has been updated from 0.18.0 to 0.19.0, which brings some breaking changes. See the [upstream release notes](https://github.com/sayanarijit/xplr/releases/tag/v0.19.0) for more details.
 
 - Configuring multiple GitHub runners is now possible through `services.github-runners.<name>`. The option `services.github-runner` remains.
diff --git a/pkgs/tools/backup/borgbackup/default.nix b/pkgs/tools/backup/borgbackup/default.nix
index 9bc3dfefd4ae..aa2bde41bf9c 100644
--- a/pkgs/tools/backup/borgbackup/default.nix
+++ b/pkgs/tools/backup/borgbackup/default.nix
@@ -22,6 +22,12 @@ python3.pkgs.buildPythonApplication rec {
     sha256 = "sha256-1zBodEPxvrYCsdcrrjYxj2+WVIGPzcUEWFQOxXnlcmA=";
   };
 
+  patches = [
+    # Don't exit with an error on changed files warning
+    # https://github.com/NixOS/nixpkgs/issues/177733
+    ./dont-error-on-changed-files.patch
+  ];
+
   postPatch = ''
     # sandbox does not support setuid/setgid/sticky bits
     substituteInPlace src/borg/testsuite/archiver.py \
diff --git a/pkgs/tools/backup/borgbackup/dont-error-on-changed-files.patch b/pkgs/tools/backup/borgbackup/dont-error-on-changed-files.patch
new file mode 100644
index 000000000000..2a76a83ff28f
--- /dev/null
+++ b/pkgs/tools/backup/borgbackup/dont-error-on-changed-files.patch
@@ -0,0 +1,21 @@
+diff --git a/src/borg/archiver.py b/src/borg/archiver.py
+index 8afc4079..766ec12a 100644
+--- a/src/borg/archiver.py
++++ b/src/borg/archiver.py
+@@ -565,7 +565,7 @@ def create_inner(archive, cache, fso):
+                         self.print_warning('%s: %s', path, e)
+                         status = 'E'
+                     if status == 'C':
+-                        self.print_warning('%s: file changed while we backed it up', path)
++                        print(f'{path}: file changed while we backed it up', file=sys.stderr)
+                     self.print_file_status(status, path)
+                 if args.paths_from_command:
+                     rc = proc.wait()
+@@ -827,7 +827,7 @@ def _rec_walk(self, *, path, parent_fd, name, fso, cache, matcher,
+             self.print_warning('%s: %s', path, e)
+             status = 'E'
+         if status == 'C':
+-            self.print_warning('%s: file changed while we backed it up', path)
++            print(f'{path}: file changed while we backed it up', file=sys.stderr)
+         if not recurse_excluded_dir:
+             self.print_file_status(status, path)
