From: "langfingaz" <langfingaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Package_=E2=80=98r8168-6.1.53=E2=80=99_is_marked_as_broken?=
Date: Wed, 20 Sep 2023 16:47:49 +0000
Message-ID: <256329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256329
X-GitHub-Login: langfingaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I would like to use the r8168 driver, but its package is currently marked as broken.

### Steps To Reproduce
Steps to reproduce the behavior:

Add this to your NixOS config (on channel 23.05) and try to build it:

```nix
  boot.extraModulePackages = [
    config.boot.kernelPackages.r8168
  ];
```

I get this error:

```console
[ERROR]   stderr) error: Package ‘r8168-6.1.53-8.048.03’ in /nix/store/3iyx3gjj3hvpd7a0bmwbp4c3jbqksd4b-nixpkgs-src/pkgs/os-specific/linux/r8168/default.nix:48 is marked as broken, refusing to evaluate.
[ERROR]   stderr) 
[ERROR]   stderr)        a) To temporarily allow broken packages, you can use an environment variable
[ERROR]   stderr)           for a single invocation of the nix tools.
[ERROR]   stderr) 
[ERROR]   stderr)             $ export NIXPKGS_ALLOW_BROKEN=1
[ERROR]   stderr) 
[ERROR]   stderr)         Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
[ERROR]   stderr)         (Flake) command, `--impure` must be passed in order to read this
[ERROR]   stderr)         environment variable.
[ERROR]   stderr) 
[ERROR]   stderr)        b) For `nixos-rebuild` you can set
[ERROR]   stderr)          { nixpkgs.config.allowBroken = true; }
[ERROR]   stderr)        in configuration.nix to override this.
[ERROR]   stderr) 
[ERROR]   stderr)        c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
[ERROR]   stderr)          { allowBroken = true; }
[ERROR]   stderr)        to ~/.config/nixpkgs/config.nix.
[ERROR]   stderr) (use '--show-trace' to show detailed location information)
```

### Expected behavior

There should be no error.

### Screenshots

### Additional context

### Notify maintainers

@timokau 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.53, NixOS, 23.05 (Stoat), 23.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256329
