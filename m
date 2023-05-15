From: "greaka" <greaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: buildRustPackage
Date: Mon, 15 May 2023 14:20:54 +0000
Message-ID: <232052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232052
X-GitHub-Login: greaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build anything using rust build package with a git dependency that uses workspaces and `package.publish = true`.

Issue is here: https://github.com/NixOS/nixpkgs/blob/42bfe21cb089d04cfe5696eb14959113776de8e2/pkgs/build-support/rust/replace-workspace-values.py#L21

`table[key]` is not an iterable, because `publish = true` returns a bool.

### Build log
```
Traceback (most recent call last):
  File "/nix/store/ahm82yipa4px066krw1vqsrfzfg74l29-replace-workspace-values", line 104, in <module>
    main()
  File "/nix/store/ahm82yipa4px066krw1vqsrfzfg74l29-replace-workspace-values", line 84, in main
    changed |= replace_key(
  File "/nix/store/ahm82yipa4px066krw1vqsrfzfg74l29-replace-workspace-values", line 22, in replace_key
    if "workspace" in table[key] and table[key]["workspace"] is True:
TypeError: argument of type 'bool' is not iterable
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@winterqt @DeeUnderscore

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.13-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.0`
 - channels(root): `"nixpkgs"`
 - channels(greaka): `"nixpkgs-23.05pre438170.57dbff4228a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/232052
