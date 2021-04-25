From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests: update to work with DynamicUser change
Date: Sun, 25 Apr 2021 00:06:51 +0000
Message-ID: <120571.patch.4e5f09d6ce24@nixpkgs.nixlore.dev>
In-Reply-To: <120571@nixpkgs.nixlore.dev>
References: <120571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120571/commits/4e5f09d6ce243d741131ad315d2eb83c50a4c05d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The local job wants to write to /root/back:up, so it is crucial that it
runs as root, make that explicit.

The `archiveName` option cannot be modified in `preHook` any longer,
since it is not inserted into the backup script any longer. Instead we
parse the archive name dynamically from `borg list` now.

Converted the local jobset to f'-strings, to make them easier to parse.
---
 nixos/tests/borgbackup.nix | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/nixos/tests/borgbackup.nix b/nixos/tests/borgbackup.nix
index fae1d2d07138..c78182d23d2d 100644
--- a/nixos/tests/borgbackup.nix
+++ b/nixos/tests/borgbackup.nix
@@ -7,7 +7,6 @@ let
   keepFile = "important_file";
   keepFileData = "important_data";
   localRepo = "/root/back:up";
-  archiveName = "my_archive";
   remoteRepo = "borg@server:."; # No need to specify path
   privateKey = pkgs.writeText "id_ed25519" ''
     -----BEGIN OPENSSH PRIVATE KEY-----
@@ -45,12 +44,10 @@ in {
       services.borgbackup.jobs = {
 
         local = {
+          user = "root";
+          group = "root";
           paths = dataDir;
           repo = localRepo;
-          preHook = ''
-            # Don't append a timestamp
-            archiveName="${archiveName}"
-          '';
           encryption = {
             mode = "repokey";
             inherit passphrase;
@@ -128,19 +125,21 @@ in {
         client.systemctl("start --wait borgbackup-job-local")
         client.fail("systemctl is-failed borgbackup-job-local")
         # Make sure exactly one archive has been created
-        assert int(client.succeed("{} list '${localRepo}' | wc -l".format(borg))) > 0
+        assert int(client.succeed(f"{borg} list '${localRepo}' | wc -l")) > 0
+        # Retrieve the archive name
+        archive_name = client.succeed(
+            f"{borg} list '${localRepo}' | cut -d' ' -f1"
+        ).rstrip()
         # Make sure excludeFile has been excluded
         client.fail(
-            "{} list '${localRepo}::${archiveName}' | grep -qF '${excludeFile}'".format(borg)
+            f"{borg} list '${localRepo}::{archive_name}' | grep -qF '${excludeFile}'"
         )
         # Make sure keepFile has the correct content
-        client.succeed("{} extract '${localRepo}::${archiveName}'".format(borg))
+        client.succeed(f"{borg} extract '${localRepo}::{archive_name}'")
         assert "${keepFileData}" in client.succeed("cat ${dataDir}/${keepFile}")
         # Make sure the same is true when using `borg mount`
         client.succeed(
-            "mkdir -p /mnt/borg && {} mount '${localRepo}::${archiveName}' /mnt/borg".format(
-                borg
-            )
+            f"mkdir -p /mnt/borg && {borg} mount '${localRepo}::{archive_name}' /mnt/borg"
         )
         assert "${keepFileData}" in client.succeed(
             "cat /mnt/borg/${dataDir}/${keepFile}"
