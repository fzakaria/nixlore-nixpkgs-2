From: "stellarhoof" <stellarhoof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Collision between lua and luajit while using `makeNeovimConfig`
Date: Sat, 18 Sep 2021 23:54:12 +0000
Message-ID: <138477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138477
X-GitHub-Login: stellarhoof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Neovim cannot be built with `makeNeovimConfig` if `extraLuaPackages` is specified.

### Steps To Reproduce
This nixos configuration
```
  environment.systemPackages = with pkgs; [
    (wrapNeovimUnstable neovim-unwrapped (neovimUtils.makeNeovimConfig {
      extraLuaPackages = (_: [ luaPackages.alt-getopt ]);
    }))
  ];
```

yields

```
error: builder for '/nix/store/hijdli9my3a0qgcda6krqbj7x9zv09lg-luajit-2.1.0-2021-08-12-env.drv' failed with exit code 25;
       last 1 log lines:
       > error: collision between `/nix/store/8m8lq8yscmcq8bbrr9497jr8agdrlnsi-lua-5.2.4/bin/lua' and `/nix/store/cg74mc1lcv8w4vvrpn5198085i1nym1b-luajit-2.1.0-2021-08-12/bin/lua'
       For full logs, run 'nix log /nix/store/hijdli9my3a0qgcda6krqbj7x9zv09lg-luajit-2.1.0-2021-08-12-env.drv'.
error: 1 dependencies of derivation '/nix/store/ll2vzd860ipjg52slhadc7cjf8mhrxb7-neovim-0.5.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/43fp80fkwq5hw581h6w9i8j90wzav48h-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4b3n59hz33pqjq4k314ykm53zpd3fbmc-nixos-system-nixos-21.11.20210918.0e575a4.drv' failed to build
```

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.63, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210908_3c56f62`
 - channels(root): `"nixos-21.05.2734.74d017edb67"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: neovim-unwrapped
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138477
