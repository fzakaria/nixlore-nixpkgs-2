From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: navidrome fails to build
Date: Thu, 15 Sep 2022 02:53:35 +0000
Message-ID: <191263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191263
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Try to build `navidrome` on `nixos-unstable:`
```bash
$ nix-shell -p navidrome -I nixpkgs=https://nixos.org/channels/nixos-unstable/nixexprs.tar.xz
```

### Build log

https://gist.github.com/al3xtjames/4a04744f6729a5d2e1d7d6f87ac050c5

### Additional context

This is the first failed run on Hydra: https://hydra.nixos.org/build/188603733
I haven't tried to bisect it yet, but maybe it's caused by the move to OpenSSL 3?

### Notify maintainers
@aciceri
@squalus 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.63-hardened1, NixOS, 22.11 (Raccoon), 22.11.20220912.5f326e2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - channels(alex): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191263
