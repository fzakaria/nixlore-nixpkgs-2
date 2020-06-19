From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?nixos/zfs-replication:_expected_"=C3=A2lz4c=C3=A2"_command_miss?= =?utf-8?q?ing?=
Date: Fri, 19 Jun 2020 19:43:28 +0000
Message-ID: <91122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91122
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm testing `services.zfs.autoReplication` out with the following configuration:
```nix
services.zfs.autoReplication = {
  enable = true;
  username = "root";
  host = "tmplt.dev";
  identityFilePath = /root/.ssh/id_backup;
  localFilesystem = "rpool/media/music";
  remoteFilesystem = "rpool/test_backup_music";
  followDelete = false;
};
```
Which yields the following:
```
# systemctl start zfs-replication
# systemctl status zfs-replication
● zfs-replication.service - ZFS Snapshot Replication
   Loaded: loaded (/nix/store/9vbrvymsbwg9590h05jq0jfdpi4x98gs-unit-zfs-replication.service/zfs-replication.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Fri 2020-06-19 21:30:55 CEST; 6min ago
     Docs: https://github.com/alunduil/zfs-replicate
  Process: 31171 ExecStart=/nix/store/amjy2bz5y33xjkyv0p4bhd201pffxwqh-zfs-replicate-1.1.14/bin/zfs-replicate --recursive -l root -i /root/.ssh/id_backup tmplt.dev rpool/test_backup_music rpool/media/music (code=exited, status=1/FAILURE)
 Main PID: 31171 (code=exited, status=1/FAILURE)
       IP: 18.9K in, 197.3K out
      CPU: 286ms

Jun 19 21:30:53 dulcia systemd[1]: Started ZFS Snapshot Replication.
Jun 19 21:30:55 dulcia zfs-replicate[31171]: Error: failed to create snapshot: 'rpool/media/music@initial': b'/usr/bin/env: \xe2\x80\x98lz4c\xe2\x80\x99: No such file or
directory\ncannot receive: failed to read from stream\n'
Jun 19 21:30:55 dulcia systemd[1]: zfs-replication.service: Main process exited, code=exited, status=1/FAILURE
Jun 19 21:30:55 dulcia systemd[1]: zfs-replication.service: Failed with result 'exit-code'.
Jun 19 21:30:55 dulcia systemd[1]: zfs-replication.service: Consumed 286ms CPU time, received 16.6K IP traffic, sent 61.3K IP traffic.
```
The error message, decoded, says:
```
$ python
>>> print('/usr/bin/env: \xe2\x80\x98lz4c\xe2\x80\x99: No such file or directory\ncannot receive: failed to read from stream\n')
/usr/bin/env: âlz4câ: No such file or directory
cannot receive: failed to read from stream
```

**To Reproduce**
Steps to reproduce the behavior:
1. Subscribe to `nixos-20.03-small`
2. Configure expected zfs datasets, create snapshot, generate keys, etc...
3. Deploy client host with the above configuration.
4. `systemctl start zfs-replication`

**Expected behavior**
A transmission of a snapshot from the client to tmplt.dev


**Notify maintainers**
@alunduil 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.36, NixOS, 20.03.2265.199de046888 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(tmplt): `"nixos-20.09pre221814.10100a97c89"`
 - channels(root): `"nixos-20.03.2260.7bb2e7e0f69"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91122
