From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZFS: Request encryption credentials only for selected pools and datasets
Date: Sat, 18 Jul 2020 06:32:58 +0000
Message-ID: <93389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93389
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I have a ZFS pool with approximately the following layout:
```
$ zfs list -o name,mountpoint,keylocation
NAME                       MOUNTPOINT  KEYLOCATION
rpool                      none        file:///dev/mapper/cryptkey
rpool/backup               none        none
rpool/backup/test          none        none
rpool/backup/test/home     none        prompt
rpool/backup/test/persist  none        prompt
rpool/local                none        none
rpool/local/nix            legacy      none
rpool/local/root           legacy      none
rpool/local/home           legacy      none
```
The datasets under `rpool/local` are those that the local system is installed on and the datasets under `rpool/backup` are backups from a different machine received via `zfs receive`.  All datasets are using native ZFS encryption, however, datasets under `rpool/backup` are encrypted with a different key (that of the machine that sent the backups) than the rest of the pool.  When I boot, the initrd will query me for the key for `rpool/backup/test/home` and `rpool/backup/test/persist` but this key is not available and I also don't want to make it available for obvious reasons.

The culprit lies in this statement in the `boot.initrd.postDeviceCommands`:
https://github.com/NixOS/nixpkgs/blob/5da2d61bd4fc0f3d7829d132dc9c809ab15f8532/nixos/modules/tasks/filesystems/zfs.nix#L422-L424
This forces loading of *all* keys, which is a good default, but cannot easily be overridden.  My current workaround for this is to turn this off and only load the key for `rpool` manually.
```nix
{
  boot.zfs.requestEncryptionCredentials = false;
  boot.initrd.postDeviceCommands = lib.mkAfter ''
    zfs load-key rpool
  '';
}
```
To this end I would like to propose the following patch by which it should be possible to load the key only for the specified datasets.
```patch
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -191,13 +191,14 @@ in
       };
 
       requestEncryptionCredentials = mkOption {
-        type = types.bool;
+        type = types.either types.bool (types.listOf types.str);
         default = true;
+        example = [ "tank" "data" ];
         description = ''
-          Request encryption keys or passwords for all encrypted datasets on import.
-          For root pools the encryption key can be supplied via both an
-          interactive prompt (keylocation=prompt) and from a file
-          (keylocation=file://).
+          Request encryption keys or passwords for all or only a specified set
+          of encrypted datasets on import. For root pools the encryption key
+          can be supplied via both an interactive prompt (keylocation=prompt)
+          and from a file (keylocation=file://).
         '';
       };
 
@@ -419,9 +420,13 @@ in
               fi
               poolImported "${pool}" || poolImport "${pool}"  # Try one last time, e.g. to import a degraded pool.
             fi
-            ${lib.optionalString cfgZfs.requestEncryptionCredentials ''
-              zfs load-key -a
-            ''}
+            ${if isBool cfgZfs.requestEncryptionCredentials
+              then optionalString cfgZfs.requestEncryptionCredentials ''
+                zfs load-key -a
+              ''
+              else concatMapStrings (fs: ''
+                zfs load-key ${fs}
+              '') cfgZfs.requestEncryptionCredentials}
         '') rootPools));
       };
 
@@ -517,9 +522,18 @@ in
               done
               poolImported "${pool}" || poolImport "${pool}"  # Try one last time, e.g. to import a degraded pool.
               if poolImported "${pool}"; then
-                ${optionalString cfgZfs.requestEncryptionCredentials ''
+                ${optionalString (if isBool cfgZfs.requestEncryptionCredentials
+                                  then cfgZfs.requestEncryptionCredentials
+                                  else cfgZfs.requestEncryptionCredentials != []) ''
                   ${packages.zfsUser}/sbin/zfs list -rHo name,keylocation ${pool} | while IFS=$'\t' read ds kl; do
-                    (case "$kl" in
+                    (${if isBool cfgZfs.requestEncryptionCredentials
+                       then "" # requestEncryptionCredentials was true, so we loop over all (we insert no check)
+                       else ''
+                         if ! echo '${concatStringsSep cfgZfs.requestEncryptionCredentials "\n"}' | grep -qx "$ds"; then
+                           continue
+                         fi
+                       ''}
+                    case "$kl" in
                       none )
                         ;;
                       prompt )
```
**To Reproduce**
Steps to reproduce the behavior:
1. Setup NixOS with an encrypted ZFS pool
2. Create a dataset with a different encryption key and set `keylocation=prompt`
3. Pretend you lost the key for this new dataset
4. Reboot
5. Multiple errors when mounting due to the lack of keys

**Expected behavior**
It should be possible to restrict for which pools and datasets to query encryption credentials.

**Screenshots**
N/A

**Additional context**
N/A

**Notify maintainers**

@Mic92 @woffs @aij @ElvishJerricco @Baughn

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.49, NixOS, 20.03.2411.30fb4e1e206 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: boot.zfs.requestEncryptionCredentials
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93389
