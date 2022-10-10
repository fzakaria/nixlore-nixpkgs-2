From: "abhillman" <abhillman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't Build Graphical Image for aarch64
Date: Mon, 10 Oct 2022 06:11:59 +0000
Message-ID: <195325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195325
X-GitHub-Login: abhillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. `docker run -it nixos/nix bash`
2. `git clone git@github.com:NixOS/nixpkgs.git --depth 1`
3. `git fetch --depth 1 origin ce6aa13369b667ac2542593170993504932eb836` # release 22.05
4. `git checkout ce6aa13369b667ac2542593170993504932eb836`
5. cd `nixpkgs/nixos`
6. apply this patch https://github.com/NixOS/nixpkgs/pull/195321/commits/a6380db96e53b3bfc1969410c656fd0eb1ad82b2
7. `nix-build -A config.system.build.isoImage -I nixos-config=modules/installer/cd-dvd/installation-cd-graphical-gnome.nix default.nix`

### Build log

https://gist.github.com/abhillman/10cba98e3f160738cd498f112d9b5571

### Additional context
n/a

### Notify maintainers

### Metadata
```console
bash-4.4# nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/g4f1lvnwxydbwbcis9i1w9gp084vdi0q-nix-info
copying path '/nix/store/g4f1lvnwxydbwbcis9i1w9gp084vdi0q-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-linux"`
 - host os: `Linux 5.10.124-linuxkit`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.6.0`
 - channels(root): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195325
