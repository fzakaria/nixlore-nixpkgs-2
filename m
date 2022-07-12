From: "LoganBarnett" <LoganBarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libressl fails to build on aarch64-darwin
Date: Tue, 12 Jul 2022 06:10:16 +0000
Message-ID: <181187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181187
X-GitHub-Login: LoganBarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build `libressl` via `nix-shell -p libressl` (might need to be from `aarch64-darwin`).
2. Observe test 68 `rc4test` fail.

### Build log
https://gist.github.com/LoganBarnett/0bfb5d35fed0509b7fd6cdf424fe6afc

### Additional context
I can build `libressl_3_4` just fine, though that's just for additional context. I'm not suggesting a rollback.

#180404 might be when the change was introduced. I don't actually know if my system was using 3.5.x prior to this build attempt. 

Thanks for helping maintain this project!

### Notify maintainers
@thoughtpolice 
@fpletz
@ajs124 (not a maintainer, but the contributor for #180404).

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (0.01 MiB download, 0.14 MiB unpacked):
  /nix/store/072148x7wcqa62cdzpgixzlm3ip96df7-DarwinTools-1
  /nix/store/vy75zc398lw109im2xfhzk5qha7xnbad-nix-info
copying path '/nix/store/072148x7wcqa62cdzpgixzlm3ip96df7-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/vy75zc398lw109im2xfhzk5qha7xnbad-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.4.0, macOS 12.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.6.1`
 - channels(logan): `"home-manager, nixpkgs"`
 - channels(root): `"home-manager, nixpkgs"`
 - nixpkgs: `/Users/logan/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181187
