From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Some packages installed with environment.systemPackages do not have their binaries in PATH
Date: Sun, 17 Apr 2022 21:24:02 +0000
Message-ID: <169111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169111
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I have included `gettext` into `environment.systemPackages`, but I cannot use it from command line, i get the error:
```console
$ gettext
The program 'gettext' is not in your PATH. You can make it available in an ephemeral shell by typing:
  nix-shell -p gettext
```
The same with `msgfmt`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Include `pkgs.gettext` into `environment.systemPackages`.
2. Try to execute `gettext` from command line.

### Expected behavior
Either the installed binaries should be in `PATH`, or there should be a simple and well documented method to put them in `PATH`.

### Additional context

### Notify maintainers

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.111, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(alexey): `""`
 - channels(root): `"nixos-21.11.337090.0a862f558d4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169111
