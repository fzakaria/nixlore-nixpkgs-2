From: "peterbecich" <peterbecich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Broken package `spago`
Date: Sun, 03 Sep 2023 23:18:41 +0000
Message-ID: <253198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253198
X-GitHub-Login: peterbecich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug


```
error: builder for '/nix/store/b5ipclnswinvi5dk47yl0czpwdmzl0xz-spago-0.20.9.drv' failed with exit code 1;
       last 10 log lines:
       >    |
       > 33 |   let config = Watch.defaultConfig { Watch.confDebounce = Watch.NoDebounce }
       >    |                                      ^^^^^^^^^^^^^^^^^^
       >
       > src/Spago/Watch.hs:33:59: error:
       >     Not in scope: data constructor ‘Watch.NoDebounce’
       >     Module ‘System.FSNotify’ does not export ‘NoDebounce’.
       >    |
       > 33 |   let config = Watch.defaultConfig { Watch.confDebounce = Watch.NoDebounce }
       >    |                                                           ^^^^^^^^^^^^^^^^
       For full logs, run 'nix log /nix/store/b5ipclnswinvi5dk47yl0czpwdmzl0xz-spago-0.20.9.drv'.
```

### Steps To Reproduce
Steps to reproduce the behavior:

```
nix build github:nixos/nixpkgs#spago 
```

or

```
nix build github:nixos/nixpkgs/nixpkgs-unstable#spago 
```

### Expected behavior
Successful build

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

https://github.com/purescript/spago

https://search.nixos.org/packages?channel=unstable&show=spago&from=0&size=50&sort=relevance&type=packages&query=spago

### Notify maintainers

no maintainers listed

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.0-11-amd64, Debian GNU/Linux, 12 (bookworm), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(peterbecich): `"nixos, nixpkgs"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/home/peterbecich/.nix-defexpr/channels/nixpkgs`


```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253198
