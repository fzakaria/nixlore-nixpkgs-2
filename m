From: "aswan89" <aswan89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jellyfin 10.8.0 fails to build on arm64/raspberry pi
Date: Wed, 29 Jun 2022 02:41:48 +0000
Message-ID: <179512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179512
X-GitHub-Login: aswan89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p jellyfin` or enable jellyfin in `configuration.nix` via `services.jellyfin.enable = true;`

### Build log
https://gist.github.com/aswan89/68fcef5a43f2fb3567426bead71475e1

### Additional context
Based on a review of the nixpkgs source it seems like the issue is that the relevant dotNet packages (`Microsoft.NETCore.App.Runtime.linux-arm64` and `Microsoft.AspNetCore.App.Runtime.linux-arm64`) aren't present in `nuget-deps.nix`, but I don't know if they need to be listed explicitly or not.

### Notify maintainers
 @nyanloutre @minijackson @purcell @jojosch

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"                                                                                                                            
 - system: `"aarch64-linux"`
 - host os: `Linux 5.10.118, NixOS, 22.11 (Raccoon), 22.11pre387296.6141b8932a5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179512
