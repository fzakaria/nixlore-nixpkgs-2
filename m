From: "a12l" <a12l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: syncoid user doesn't get dataset permissions
Date: Thu, 17 Feb 2022 00:58:53 +0000
Message-ID: <160403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160403
X-GitHub-Login: a12l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The user `syncoid` doesn't receive the ZFS permissions that's listed in `localSourceAllow`.
```
$ zfs allow zroot/HOST/persistent
[empty]

$ zfs allow zroot/USERDATA/home/A12L/long-term
---- Permissions on zroot/USERDATA/home/A12L -------------------------
Local+Descendent permissions:
        user a12l create,diff,mount,rename,rollback,snapshot

$ zfs allow zroot/USERDATA/home/A12L/zettelkasten
---- Permissions on zroot/USERDATA/home/A12L -------------------------
Local+Descendent permissions:
        user a12l create,diff,mount,rename,rollback,snapshot
```
The above datasets is listed in `services.syncoid.commands`, and I don't edit the value of `user`; `localSourceAllow`; or `commands.<name>.localSourceAllow`.
```
services.syncoid = {
  enable = true;

  sshKey = /var/lib/syncoid/.ssh/id_ed25519;

  commands = {
    "zroot/HOST/persistent" = {
      target = "user@remote.host.com:p-desktop1/persistent";
      sendOptions = "raw";
    };

    "zroot/USERDATA/home/A12L/long-term" = {
      target = "user@remote.host.com:a12l/long-term";
      sendOptions = "raw";
    };

    "zroot/USERDATA/home/A12L/zettelkasten" = {
      target = "user@remote.host.com:a12l/zettelkasten";
      sendOptions = "raw";
    };
  };
};
```
I haven't forgot to rebuild and apply my configuration.

Or maybe I just misunderstand how the Syncoid module works. I couldn't find any examples on how to use it.

### Expected behavior
```
$ zfs allow zroot/HOST/persistent
---- Permissions on zroot/HOST/persistent ----------------------------
Local+Descendent permissions:
        user syncoid bookmark,hold,send,snapshot,destroy

$ zfs allow zroot/USERDATA/home/A12L/long-term
---- Permissions on zroot/USERDATA/home/A12L -------------------------
Local+Descendent permissions:
        user a12l create,diff,mount,rename,rollback,snapshot
        user syncoid bookmark,hold,send,snapshot,destroy

$ zfs allow zroot/USERDATA/home/A12L/zettelkasten
---- Permissions on zroot/USERDATA/home/A12L -------------------------
Local+Descendent permissions:
        user a12l create,diff,mount,rename,rollback,snapshot
        user syncoid bookmark,hold,send,snapshot,destroy
```
### Additional context

Syncoid is having problems synchronizing my ZFS datasets with my rsync.net account, and this is one step to get it working.
```
$ systemctl | rg syncoid
● syncoid-rsync.net-long-term.service       loaded failed failed    Syncoid ZFS synchronization from zroot/USERDATA/home/A12L/long-term to 18800@ch-s011.rsync.net:a12l/long-term
● syncoid-rsync.net-zettelkasten.service    loaded failed failed    Syncoid ZFS synchronization from zroot/USERDATA/home/A12L/zettelkasten to 18800@ch-s011.rsync.net:a12l/zettelkasten
● syncoid-zroot-HOST-persistent.service     loaded failed failed    Syncoid ZFS synchronization from zroot/HOST/persistent to 18800@ch-s011.rsync.net:p-desktop1/persistent
  syncoid-rsync.net-long-term.timer         loaded active waiting   syncoid-rsync.net-long-term.timer
  syncoid-rsync.net-zettelkasten.timer      loaded active waiting   syncoid-rsync.net-zettelkasten.timer
  syncoid-zroot-HOST-persistent.timer       loaded active waiting   syncoid-zroot-HOST-persistent.timer
```
### Notify maintainers

@ju1m @lopsided98

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/h8qx85lfhrzyyy6i20fhymafv2axqn9v-nix-info
copying path '/nix/store/h8qx85lfhrzyyy6i20fhymafv2axqn9v-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.99, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160403
