From: "x80486" <x80486@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Binaries/Commands installed with package `asdf-vm` aren't quite working
Date: Fri, 23 Jun 2023 00:29:54 +0000
Message-ID: <239269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239269
X-GitHub-Login: x80486
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I installed `asdf-vm` in `NixOS 23.05`. Everything is fine. I'm able to install `asdf` plugins and the corresponding packages. Problem is that `NixOS` is unable to recognize the registered (global or local) `asdf` packages.

### Steps To Reproduce

Steps to reproduce the behavior:

1. Install `asdf-vm`
2. Add a plugin, for instance, `asdf plugin-add nodejs`
3. Install corresponding package in any of the supported versions — `asdf install nodejs 18.16.1`
4. Register the same globally — `asdf global nodejs 18.16.1`
5. Run `node --version`

### Expected behavior

`Node.js` should be available system-wide.

### Additional context

I'm new to `NixOS`, but I think this could be a problem around the way the operating system recognizes what `asdf` installs and the locations where they are. I remember in `Arch Linux` (or almost any other conventional `Linux`) `asdf` scripts must be sourced after setting the `$PATH`.

### Notify maintainers

@bolasblack 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.01 MiB download, 0.05 MiB unpacked):
  /nix/store/5wdlffjhcr4i43sfajxcvx3lvnkryh5y-stdenv-linux
copying path '/nix/store/5wdlffjhcr4i43sfajxcvx3lvnkryh5y-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.31, NixOS, 23.05 (Stoat), 23.05.885.bb8b5735d6f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05"`
 - channels(x80486): `"home-manager-23.05.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239269
