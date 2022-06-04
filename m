From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: coq.src can't be built on darwin (UTF-8 file names?)
Date: Sat, 04 Jun 2022 10:56:38 +0000
Message-ID: <176225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176225
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Hydra fails to fetch `coq.src` when ran on darwin, blocks even linux builds as `coq.src` is a fixed-output derivation: https://hydra.nixos.org/build/179179093/nixlog/1 (linux failure: https://hydra.nixos.org/build/179240004. )

### Steps To Reproduce

I think it's the following suspicious UTF-8 path:

```
$ nix-prefetch-url --unpack https://github.com/coq/coq/archive/V8.15.2.zip
error: cannot get archive member name: Pathname coq-8.15.2/test-suite/misc/deps/αβ/UT cannot be converted from UTF-8 to current locale.

$ nix-build -A coq.src
$ ls -1 result/test-suite/misc/deps
...
'#U03b1#U03b2'
```

### Expected behavior
darwin and linux should both be able to fetch the same tarball.

### Notify maintainers
@roconnor @thoughtpolice @vbgl @Zimmi48 

### Metadata

```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.0, NixOS, 22.11 (Raccoon), 22.11pre382890.236cc2971ac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.0pre20220530_af23d38`
 - channels(root): `"nixos"`
 - channels(slyfox): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176225
