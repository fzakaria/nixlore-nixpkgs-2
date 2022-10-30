From: "mateon1" <mateon1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AdGuardHome no longer builds in non-declarative configuration
Date: Sun, 30 Oct 2022 16:05:36 +0000
Message-ID: <198665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198665
X-GitHub-Login: mateon1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. set `services.adguardhome.enabled = true;` in configuration.nix
2. rebuild
3. see assertion failures

### Build log
```
building Nix...
building the system configuration...
error:
       Failed assertions:
       - AdGuard setting dns.bind_host or dns.bind_hosts needs to be configured for a minimal working configuration
       - AdGuard setting dns.bootstrap_dns needs to be configured for a minimal working configuration
(use '--show-trace' to show detailed location information)
```

### Additional context
Related to #173938, introduced by #176701

Prior to this PR, setting just the enabled flag with no other settings builds and works correctly.
After this PR, the settings map is no longer empty by default. If you check in a nix-repl, you get:
```nix
nix-repl> config.services.adguardhome.settings
{ bind_host = "0.0.0.0"; bind_port = 3000; schema_version = 14; }
```

If non-declarative configurations are not supported anymore, this needs to be made clear, and the assertions need to be fixed so they don't check for the settings not being empty.

### Notify maintainers
Maintainers:
@numkem
@iagocq

PR author: @CRTified 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[mateon@hydra:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.34, NixOS, 22.11 (Raccoon), 22.11.git.8ee9c8d3ed0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos, nixpkgs"`
 - channels(mateon): `"nixos, nixpkgs"`
 - nixpkgs: `/home/mateon/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/198665
