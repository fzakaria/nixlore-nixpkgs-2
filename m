From: "cid-chan" <cid-chan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Borg Backup does not auto-compact prunes anymore.
Date: Wed, 12 Oct 2022 16:15:39 +0000
Message-ID: <195679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195679
X-GitHub-Login: cid-chan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The borg-backup-service has the ability to use `borg prune` to reclaim disk space. Since BorgBackup 1.2.0 (Released Feb 2022), this must be done manually using the command `borg compact`. If this command is not run regularily, the backup-space will fill.

A fix would be to either implement a new service-option to regularly run `borg compact` on a different schedule or run `borg compact` on every prune.

### Steps To Reproduce
Update to Borg 1.2.0 and use the `services.borgbackup.jobs.<name>.prune`-options.

### Expected behavior
Borg Backup disk space is reclaimed when a prune happens.

### Additional context
https://borgbackup.readthedocs.io/en/stable/changes.html#version-1-2-2-2022-08-20 > Compatibility Notes states:
> `freeing repository space only happens when “borg compact” is invoked.`

### Notify maintainers
@flokli @dotlambda @globin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195679
