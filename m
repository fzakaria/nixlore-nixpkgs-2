From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildMaven duplicate dependencies don't build any longer
Date: Wed, 09 Nov 2022 01:05:09 +0000
Message-ID: <200312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200312
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A maven project doesn't build any longer probably since #100634

https://github.com/zeratax/nur-packages/blob/39e82f546c9dca6431d15d9ca179ef912104a8cd/pkgs/bukkit-plugins/harbor/default.nix

which is a derivation for https://github.com/nkomarn/harbor/tree/1.6.3

not sure if this is so much a `buildMaven` issue or a issue with the `project.json` which it uses so i filed an issue here too: https://github.com/NixOS/mvn2nix-maven-plugin/issues/30 

### Steps To Reproduce
Steps to reproduce the behavior:
1. create a `project.json` with https://github.com/NixOS/mvn2nix-maven-plugin
2. build the project

I assume this requires a maven project with cyclic dependencies

### Additional context
```console
these 2 derivations will be built:
  /nix/store/m2pdqkz55q90c56nibp2dxg80jbv49rc-maven-repository.drv
  /nix/store/76fylvki3d6y79n3y3glfvgm9dm48szm-harbor-1.6.3.drv
building '/nix/store/m2pdqkz55q90c56nibp2dxg80jbv49rc-maven-repository.drv'...
ln: failed to create symbolic link 'org/spigotmc/spigot-api/1.14.4-R0.1-SNAPSHOT/maven-metadata-spigotmc-repo.xml': File exists
error: builder for '/nix/store/m2pdqkz55q90c56nibp2dxg80jbv49rc-maven-repository.drv' failed with exit code 1;
       last 1 log lines:
       > ln: failed to create symbolic link 'org/spigotmc/spigot-api/1.14.4-R0.1-SNAPSHOT/maven-metadata-spigotmc-repo.xml': File exists
       For full logs, run 'nix log /nix/store/m2pdqkz55q90c56nibp2dxg80jbv49rc-maven-repository.drv'.
error: 1 dependencies of derivation '/nix/store/76fylvki3d6y79n3y3glfvgm9dm48szm-harbor-1.6.3.drv' failed to build
```

### Notify maintainers
@fzakaria 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[nixos@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.68.1-microsoft-standard-WSL2, NixOS, 22.11 (Raccoon), 22.11pre424584.667e5581d16`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"home-manager-22.05.tar.gz, nixos, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200312
