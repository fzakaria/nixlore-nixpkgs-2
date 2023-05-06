From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: androidenv: the error messages when a package is missed are not helpful
Date: Sat, 06 May 2023 15:00:02 +0000
Message-ID: <230354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230354
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem
Currently if someone set a wrong version for an Android package it'll show something like
```
$ nix-shell
error: attribute '32.1.12' missing

       at nixpkgs/pkgs/development/mobile/androidenv/compose-android-packages.nix:165:15:

          164|     inherit deployAndroidPackage os;
          165|     package = packages.emulator.${emulatorVersion};
             |               ^
          166|
       Did you mean 32.1.8?
(use '--show-trace' to show detailed location information)
```
which is a good message, but usually it's not so helpful, at least for me, because usually my intention is to find out what are the other options.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open [examples/shell.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/mobile/androidenv/examples/shell.nix)
2. Edit `emulator = "31.3.14";` to `emulator = "32.3.12";;`
3. Run `cd ${PATH_TO_ANDROIDENV_DIR}/examples` 
4. Run `nix-shell`

### Expected behavior
In fact to fix the issue I created a [PR](https://github.com/NixOS/nixpkgs/pull/227669) a while ago, and here I'm looking for the feedbacks and reviewers. The result in that PR for above scenario is
```
$ nix-shell
error: The version 32.1.12 is missing in package emulator.
       The only available versions are 31.3.10, 31.3.14, 32.1.8.
(use '--show-trace' to show detailed location information)
```

### Notify maintainers
@numinit @Ekleog @Stunkymonkey @jakobkukla @VergeDX @Artturin

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.8, NixOS, 22.11 (Raccoon), 22.11.2050.cc4bb87f545`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11, nixos-hardware"`
 - channels(hadi): `"home-manager-22.11.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230354
