From: "tandy-1000" <tandy-1000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: readarr: issue when restarting through the web app
Date: Tue, 14 Mar 2023 18:02:04 +0000
Message-ID: <221195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221195
X-GitHub-Login: tandy-1000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When settings a base path in readarr, and choosing to restart through the web app, it seems to crash. If you choose to restart later and manually restart using systemctl its fine.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable service
2. Set base path in Settings > General
3. Select restart app when prompted

### Expected behavior
The service should restart as expected and the web app will reload.

### Screenshots
```
Mar 14 17:40:18 server Readarr[12946]: [Info] FluentMigrator.Runner.MigrationRunner: => 0.0076958s
Mar 14 17:40:19 server Readarr[12946]: [Info] QualityProfileService: Setting up default quality profiles
Mar 14 17:40:19 server Readarr[12946]: [Info] MetadataProfileService: Setting up standard metadata profile
Mar 14 17:40:19 server Readarr[12946]: [Info] MetadataProfileService: Setting up empty metadata profile
Mar 14 17:40:19 server dotnet[12946]: SQLite error (1): near "SHOW": syntax error in "SHOW server_version"
Mar 14 17:42:01 server dotnet[12946]: SQLite error (1): near "SHOW": syntax error in "SHOW server_version"
Mar 14 17:42:13 server Readarr[12946]: [Info] LifecycleService: Restart requested.
Mar 14 17:42:13 server Readarr[12946]: [Info] CommandExecutor: Shutting down task execution
Mar 14 17:42:13 server Readarr[12946]: [Info] Scheduler: Shutting down scheduler
Mar 14 17:42:13 server Readarr[13486]: The command could not be loaded, possibly because:
Mar 14 17:42:13 server Readarr[13486]:   * You intended to execute a .NET application:
Mar 14 17:42:13 server Readarr[13486]:       The application '/data=/var/lib/readarr' does not exist.
Mar 14 17:42:13 server Readarr[13486]:   * You intended to execute a .NET SDK command:
Mar 14 17:42:13 server Readarr[13486]:       No .NET SDKs were found.
Mar 14 17:42:13 server Readarr[13486]: Download a .NET SDK:
Mar 14 17:42:13 server Readarr[13486]: https://aka.ms/dotnet-download
Mar 14 17:42:13 server Readarr[13486]: Learn about SDK resolution:
Mar 14 17:42:13 server Readarr[13486]: https://aka.ms/dotnet/sdk-not-found
```
### Notify maintainers
 @jocelynthode

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.2.5, NixOS, 23.05 (Stoat), 23.05.20230313.8e3fad8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/zs8vmjqgdi50bhiawx4wah6ybzsr79r5-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221195
