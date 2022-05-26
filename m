From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: torsocks git: GLIBC_2.34 not found
Date: Thu, 26 May 2022 08:13:29 +0000
Message-ID: <174696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174696
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

torsocks and git dont work together

### Steps To Reproduce


```
torsocks git
git: /nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/k6xbf9xaybl5ldyd4286806sr6jyzzaf-torsocks-2.3.0/lib/torsocks/libtorsocks.so)
```

libtorsocks needs glibc-2.34
git needs glibc-2.33

```
ldd /nix/store/k6xbf9xaybl5ldyd4286806sr6jyzzaf-torsocks-2.3.0/lib/torsocks/libtorsocks.so | grep libc.so.6
        libc.so.6 => /nix/store/ayrsyv7npr0lcbann4k9lxr19x813f0z-glibc-2.34-115/lib/libc.so.6 (0x00007fe39829e000)

ldd /nix/store/hip74x4rchk3qa47ga1pl7sl68xd133z-git-2.32.0/bin/git  | grep libc.so.6
	libc.so.6 => /nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47/lib/libc.so.6 (0x00007f01113f5000)
```

`torsocks git` does

```
LD_PRELOAD=/nix/store/k6xbf9xaybl5ldyd4286806sr6jyzzaf-torsocks-2.3.0/lib/torsocks/libtorsocks.so git
```

preloading glibc 2.34 fails with `undefined symbol: __nptl_change_stack_perm, version GLIBC_PRIVATE`

```
LD_PRELOAD="/nix/store/ayrsyv7npr0lcbann4k9lxr19x813f0z-glibc-2.34-115/lib/libc.so.6 /nix/store/k6xbf9xaybl5ldyd4286806sr6jyzzaf-torsocks-2.3.0/lib/torsocks/libtorsocks.so" git
git: symbol lookup error: /nix/store/ayrsyv7npr0lcbann4k9lxr19x813f0z-glibc-2.34-115/lib/libc.so.6: undefined symbol: __nptl_change_stack_perm, version GLIBC_PRIVATE
```

### Notify maintainers

@thoughtpolice (maintainer of torsocks)

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.36, NixOS, 22.05 (Quokka), 22.05.20220501.05ced71`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0pre20220411_f7276bc`
 - channels(user): `""`
 - channels(root): `"nixpkgs-unstable-e9545762b032559c27d8ec9141ed63ceca1aa1ac"`
 - nixpkgs: `/nix/store/56cw25pkwzn1w13yzhn9wqhcv1qs9wkq-source`
```

related #170897

---
GitHub: https://github.com/NixOS/nixpkgs/issues/174696
