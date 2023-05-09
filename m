From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `buildDotnetModule` with `ReadyToRun` restricts the derivation to a single platform
Date: Tue, 09 May 2023 10:05:12 +0000
Message-ID: <230848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230848
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Since .NET6, the `crossgen2` used when using R2R, has been separated from the runtime. [[1]](https://learn.microsoft.com/en-us/dotnet/core/compatibility/sdk/6.0/publish-readytorun-requires-restore-change)
Therefore, when R2R is specified, `nix-build -A ${pkg}.fetch-deps` gets the platform-specific crossgen2. [[2]](https://github.com/NixOS/nixpkgs/pull/229434#discussion_r1182326011)
At this time, crossgen2 for multiple platforms cannot coexist, so the platform of derivation is restricted.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `nix-build -A tone.passthru.fetch-deps` on platform other than "x86_64-linux".

### Expected behavior
The package can be built on multiple platforms.

### Screenshots

### Additional context
Disabling "R2R" solves this problem since the platform-dependent `crossgen2` is no longer used.
In this case, we can set it as the default value for `dotnetRestoreFlags` and `dotnetBuildFlags` (or `dotnetFlags`?).

### Notify maintainers
@IvarWithoutBones, @mdarocha, @corngood
I mentioned those who have committed to `buildDotnetModule` a lot.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.90.1-microsoft-standard-WSL2, NixOS, 23.05 (Stoat), 23.05.20230507.7975a3c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230848
