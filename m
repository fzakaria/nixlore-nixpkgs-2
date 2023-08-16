From: "j4m3s-s" <j4m3s-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Woodpecker CI does not work correctly out of the box
Date: Wed, 16 Aug 2023 19:21:16 +0000
Message-ID: <249602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249602
X-GitHub-Login: j4m3s-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Unstable versions of Woodpecker have been updated to 1.0+ which changes how the software works. It introduces backends (ssh, local, docker, kubernetes).

- exec backend as referenced in configuration.nix doesn't exist anymore
- local backend seems to need plugin-git (https://github.com/woodpecker-ci/plugin-git which can be built using buildGoPackage -- you can use `gitMinimal` for the clone part it's lighter than `git`) and apparently has issues passing the token to clone private repos (haven't investigated further)
- daemon needs a configuration file (that can apparently be empty) for some things. I'm not sure if it needs to be writable.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use services.woodpecker-*.package = unstablePkgs.woodpecker-*;
2. Errors out in the logs / the systemd service when started.

### Expected behavior
I expected to use upstream package/module to work directly

### Additional context
- Agent and server must be of the same version otherwise it doesn't work
- It makes some non-reversibles migrations to the DB so beware of your DB if you care about it ~

### Notify maintainers
@ambroisie @techknowlogick @adamcstephens

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.45, NixOS, 23.05 (Stoat)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249602
