From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam-Run should not depend on Steam
Date: Thu, 18 May 2023 15:24:54 +0000
Message-ID: <232640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232640
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Currently, Steam-Run depends on Steam itself. This results in the annoyance of having to allow Steam as an unfree package, besides being a needless installation in itself. Note that `steam-run` used to be decoupled and considered fully free. This unwanted dependency has appeared sometime during 2021 or 2022.

### Steps To Reproduce
- Try to install `steam-run` without having unfree packages allowed, from 22.11 channel.
- Try again, adding `unfreePred = pkg: builtins.elem (pkgs.lib.getName pkg) [ "steam-run" ];` to your `configuration.nix`
- Now it refuses to evaluate because you haven't enables `steam` in your `unfreePred`.

### Expected behavior
`steam-run` should preferably not be or depend on unfree packages at all. Even if it does, it should definitely not depend on Steam application itself. It's supposed to be a general-purpose tool to run Linux binaries, not just Steam games (right?).

### Notify maintainers
@jagajaga @jonringer

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.104, NixOS, 22.11 (Raccoon), 22.11.3408.a575c243c23`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(koodi): `""`
 - channels(vanhatpelit): `""`
 - channels(root): `"autumn20-20.09, nixos-22.11, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/232640
