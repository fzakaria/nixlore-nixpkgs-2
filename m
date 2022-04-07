From: "rollschild" <rollschild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [UPDATE] vim-go causes `nixos-rebuild switch --upgrade` error
Date: Thu, 07 Apr 2022 22:18:53 +0000
Message-ID: <167780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167780
X-GitHub-Login: rollschild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I was doing my daily `nixos-rebuild switch --upgrade` and I saw the following error. It's the first time I see an error produced by this command.

```
building '/nix/store/rkkyc92s2h4iczsycjc0xjp55674xi5r-etc-environment.drv'...
found packages pkg (4.go) and foo (blank-import-lib.go) in /build/lint-83fdc39/testdata
testdata/errorf-custom.go:9:2: cannot find package "." in:
        /build/lint-83fdc39/vendor/github.com/pkg/errors
error: builder for '/nix/store/dsz5l71bnidizizf1isqrs8xcnz4fcwv-lint-20201208-83fdc39.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/cxv989rmg7ibzdn9y690bblvaj5csx7w-vimplugin-vim-go-2022-04-03.drv' failed to build
building '/nix/store/cikl8902bi5ih023jf0xa32g6av6wcsk-set-environment.drv'...
building '/nix/store/061bq8n6fkk6z54yxvyq8wmc449ffmry-tempy-0.7.1.tgz.drv'...
building '/nix/store/4nsx5nkvg3abbwlcmp953xxrcfzkk0fx-udev-path.drv'...
error: 1 dependencies of derivation '/nix/store/w3b72whl0dszyj6wf0ysvydjs79p3qq4-vim-pack-dir.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wxsiwwkpgcx0jwi4mpmsq3lk8hrqmiy3-init.vim.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lmaqv463ndykbx12iwhzk7jm5d6dvj01-neovim-0.6.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hx1mk5pfr0smrl2xh845142ickciahw7-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/craib573zib955iyc6da43mx2kn8hc5p-nixos-system-nixos-22.05pre367572.b6966d911da.drv' failed to build
```

Looks like it's either Go-related or Vim-related? But honestly it's the first time I seen those errors and I'm not quite sure how to debug.

I'm on unstable.

[UPDATE]
So I removed the `vim-go` package and rebuilt and it succeeded. I don't need `vim-go` right now so it's fine. How do I proceed? Should I contact the package maintainer instead?

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nixos-rebuild switch --upgrade`

### Expected behavior
The command succeeded without errors.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/j4iivykw30p7318k9fjzqggdys9a2msh-bash-interactive-5.1-p16-dev
copying path '/nix/store/j4iivykw30p7318k9fjzqggdys9a2msh-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.32, NixOS, 22.05 (Quokka), 22.05pre366144.bc4b9eef3ce`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(my-user-name): `""`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Thanks a lot!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167780
