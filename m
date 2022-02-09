From: "vholer" <vholer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Service mysql-backup should have type oneshot
Date: Wed, 09 Feb 2022 16:45:47 +0000
Message-ID: <158802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158802
X-GitHub-Login: vholer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Type of systemd service `mysql-backup` implemented in module `services.mysqlBackup` should be `oneshot`, instead of default unspecified `simple`.  This ensures the service is marked as started after the start script with backup task is completely finished, and not immediately just when start script is executed.

This allows to chain the dependency on backup service with other services, e.g. `mysql-backup.service` -> restic backup, and ensures the next service runs only after the previous one is started.

Same behaviour is already used in PostgreSQL backup:
https://github.com/NixOS/nixpkgs/blob/521e4d7d13b09bc0a21976b9d19abd197d4e3b1e/nixos/modules/services/backup/postgresql-backup.nix#L56

### Steps To Reproduce
Steps to reproduce the behavior:
1. `systemctl start mysql-backup.service`
2. command is finished immediately, although the backup script is still running (for large enough databases)

### Expected behavior
Service is started when backup (~ start script) is finished.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158802
