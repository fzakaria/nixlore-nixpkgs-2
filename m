From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mutagen crashes "panic: executable built with without correct tag"
Date: Wed, 17 May 2023 00:13:16 +0000
Message-ID: <232318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232318
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Mutagen crashes:

```console
$ mutagen --help
panic: executable built with without correct tag

goroutine 1 [running]:
main.init.3()
        github.com/mutagen-io/mutagen/cmd/mutagen/tagcheck.go:6 +0x27
```

### Steps To Reproduce
Steps to reproduce the behavior:
```
$ mutagen --help
```

### Expected behavior
No crash

### Notify maintainers
@marsam @sielicki 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.28, NixOS, 23.05 (Stoat), 23.05pre484309.0470f36b02e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - channels(alex): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/232318
