From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing the bind package does not enable `dig` command
Date: Thu, 07 Oct 2021 21:02:54 +0000
Message-ID: <140897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140897
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After `nix-shell -p bind` the `dig` command is not available, contrary to the "command not found" output.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enter a shell where the `dig` command is unavailable
2. Run `nix-shell -p bind`
3. Run `dig`

### Expected behavior

`dig` should run.

### Actual behavior

I get the following error message:
```text
The program 'dig' is not in your PATH. You can make it available in an
ephemeral shell by typing:
  nix-shell -p bind
```
### Additional context

An actual shell session:
```console
$ dig example.org
The program 'dig' is not in your PATH. You can make it available in an
ephemeral shell by typing:
  nix-shell -p bind
$ nix-shell -p bind
these paths will be fetched (0.26 MiB download, 1.57 MiB unpacked):
  /nix/store/946536x76q28agq77s4r13826p2q0cp9-bind-9.16.16-dev
copying path '/nix/store/946536x76q28agq77s4r13826p2q0cp9-bind-9.16.16-dev' from 'https://cache.nixos.org'...
$ dig example.org
The program 'dig' is not in your PATH. You can make it available in an
ephemeral shell by typing:
  nix-shell -p bind
```
### Notify maintainers

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.70, NixOS, 21.05.3532.aff647e2704 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05.3532.aff647e2704"`
 - channels(victor): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140897
