From: "gianarb" <gianarb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix is not tracking the available paths properly
Date: Wed, 12 Oct 2022 07:11:41 +0000
Message-ID: <195633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195633
X-GitHub-Login: gianarb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce

```
$ nixos-rebuild build-vm --flake github:/gianarb/repro#snowflake
building the system configuration...
error: access to canonical path '/nix/store/m44f7v0zw2x5h3wx8hi876z7ayzqar0c-init/init' is forbidden in restricted mode
```

### Expected behavior

The build should work without the need to use `--impure`.

### Additional context

Issue discused here https://discourse.nixos.org/t/flake-read-file-from-another-derivation-is-impure/22360/5

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/x8mymrkpsmpwyvqssjbwsq851kscf1kw-bash-interactive-5.1-p16-dev
copying path '/nix/store/x8mymrkpsmpwyvqssjbwsq851kscf1kw-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.72, NixOS, 22.05 (Quokka), 22.05.3591.e179d1e57ad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixos-22.05, unstable"`
 - channels(gianarb): `"nixpkgs-unstable-22.05pre379834.41cc1d5d958, unstable-22.11pre380124.5ce6597eca7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195633
