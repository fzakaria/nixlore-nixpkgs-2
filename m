From: "jocelynthode" <jocelynthode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.restic systemd service does not wait for network
Date: Tue, 18 Oct 2022 06:57:36 +0000
Message-ID: <196547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196547
X-GitHub-Login: jocelynthode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using `services.restic` with a remote repository such as a S3 repository. The service does not wait for the network to be ready. This causes issues when service starts on the boot due to for example a `Persistent` parameter

### Steps To Reproduce
Steps to reproduce the behavior:

Use the following config:
```
  services.restic.backups = {
    persist = {
      user = "root";
      # repository is in environmentFile
      paths = [ '/persist' ];
      extraBackupArgs = [ "--exclude-file=/etc/restic/exclude.txt" ];
      initialize = true;
      passwordFile = config.sops.secrets."restic/password".path;
      timerConfig = {
        OnCalendar = "*-*-* 12:00:00";
        Persistent = true;
      };
      pruneOpts = [
        "--keep-daily 7"
        "--keep-weekly 4"
        "--keep-monthly 3"
      ];
      environmentFile = config.sops.secrets."restic/env".path;
    };
  };
```
Due to the Persistent settings the backup will be executed on boot if we missed the `onCalendar` date
```
oct 18 08:27:03 host restic-backups-persist-pre-start[2600]: Fatal: unable to open repository at swift:repo:/nix: conn.Authenticate: Post "https://swift.example.com/identity/v3/auth/tokens": dial tcp: lookup swift.example.com: Temporary failure in name resolution
oct 18 08:27:03 host restic-backups-persist-pre-start[2640]: Fatal: create repository at swift:repo:/nix failed: conn.Authenticate: Post "https://swift.example.com/identity/v3/auth/tokens": dial tcp: lookup swift.example.com: Temporary failure in name resolution
```
### Expected behavior
The service should wait for `network-online.target` to be able to resolve and contact the remote repository

### Notify maintainers

@thiagokokada @pennae

### Metadata
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.0, NixOS, 22.11 (Raccoon), 22.11.20221013.ba187fb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196547
