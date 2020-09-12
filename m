From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: restic: prune without backup
Date: Sat, 12 Sep 2020 00:32:37 +0000
Message-ID: <97820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97820
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I want to backup daily and prune weekly.

It don't really makes sense to prune with any backup, especially when you backup many machines.

https://forum.restic.net/t/how-often-prune/1195/2

Se we might want to decouple the backup and prune job.

**To Reproduce**
Steps to reproduce the behavior:

I tried to configure a second "backup" job, that also prunes, with `paths = [];`, but that does not work.

```
  services.restic.backups.nas = {
    repository = "s3:http://127.0.0.1:9000/restic/restic";
  };

  services.restic.backups.prune = {
    repository = "s3:http://127.0.0.1:9000/restic/restic";
    s3CredentialsFile = "/etc/nixos/restic-minio";
    passwordFile = "/etc/nixos/restic-password";
    paths = [];
    pruneOpts = [ "--keep-daily 7" "--keep-weekly 5" "--keep-monthly 12" "--keep-yearly 12" ];
    timerConfig = { OnCalendar = "Mon *-*-* 07:00"; Persistent = "true"; };
  };
```

```
Sep 12 02:22:09 nas systemd[1]: Starting restic-backups-prune.service...
Sep 12 02:22:09 nas restic[15420]: Fatal: nothing to backup, please specify target files/dirs
Sep 12 02:22:09 nas systemd[1]: restic-backups-prune.service: Main process exited, code=exited, status=1/FAILURE
Sep 12 02:22:09 nas systemd[1]: restic-backups-prune.service: Failed with result 'exit-code'.
Sep 12 02:22:09 nas systemd[1]: Failed to start restic-backups-prune.service.
```

**Notify maintainers**
@mbrgm 

prune added in https://github.com/NixOS/nixpkgs/commit/c6994e90dcb463af57917780838cc4d0dc87a2b7 by @jerith666

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.56, NixOS, 20.03.2824.de3780b937d (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2824.de3780b937d, nixos-unstable-20.09pre239318.c59ea8b8a0e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: restic
# a list of nixos modules affected by the problem
module: restic
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97820
