From: "TheDelus" <TheDelus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsCross.aarch64-multiplatform.containerd: fails with Exec format error
Date: Thu, 29 Jul 2021 15:13:31 +0000
Message-ID: <131964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131964
X-GitHub-Login: TheDelus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to cross compile containerd for aarch64 the build process fails with: 

```
/nix/store/b45zavallnsvqwjs9wg9xw167jcs0935-bash-4.4-p23/bin/bash: ./gen_html: cannot execute binary file: Exec format error
```

### Steps To Reproduce
Steps to reproduce the behavior:
`nix-build https://github.com/NixOS/nixpkgs/archive/8ecc61c91a596df7d3293603a9c2384190c1b89a.tar.gz -A pkgsCross.aarch64-multiplatform.containerd`
or 
`nix-shell -p pkgsCross.aarch64-multiplatform.containerd`

### Notify maintainers
@offlinehacker
@vdemeester

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.11pre304626.8ecc61c91a5 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.14`
 - channels(fabian): `""`
 - channels(root): `"nixos-21.11pre304626.8ecc61c91a5, nixpkgs-20.09pre240338.13209156c19"`
 - nixpkgs: `/nix/store/q866kxz71g9h1wjjfa1cb2xmapxhsnbm-nixpkgs-nixos-21.05-91903ceb294dbe63a696759bfba3d23ee667f2dc
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/131964
