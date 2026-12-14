From: "ahuston-0" <ahuston-0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rocmPackages.rocm-comgr
Date: Mon, 14 Dec 2026 00:38:16 +0000
Message-ID: <602137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/602137
X-GitHub-Login: ahuston-0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214003816.yWazWN8DdIRAAkmA-SAVIRjhiYypfZYskH9zmvon2WY@z>

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

This is some form of FOD issue, so when `cache.nixos.org` or similar substitutor is available nothing fails. To repro this, you either need a builder without substitutes or to intentionally disable it. I was using gradient CI on my system which has its own substitution logic and is how i stumbled on this in the first place, so I guess I'll tag @DerDennisOP for awareness?

**TLDR: there's a set of patches that rocm-comgr uses, and the commits got rebased a few months ago so now they're gone**

The direct repro rebuilds the entire dep chain of like 200-300 drvs. The minimal repro is at the end of this section.

```sh
nix build --option substitute false 'github:NixOS/nixpkgs/c555305#rocmPackages.rocm-comgr'
```

Expected: `curl: (22) The requested URL returned error: 404`, then `error: cannot download 7002dc04863d38c57cfd2e6fc60a1cf5a613fd8e.patch from any mirror`, exit 1. On a cold store this builds 295 derivations before reaching the 1 KiB fetch.


### Minimal repro

Three things make this look fixed when it is not:

1. If the FOD output is still in the store, `nix-store --realise` is a no-op, so we delete first.
1. If its build dependencies are also absent, `--option substitute false` makes nix build those from source first. Running just the nix build starts us all the way at the stage0 tool chain, not a fun time. So we warm the  closure and  delete only the output.
1.  When I tried this originally, `nix-store --delete` refused because a temp GC root existed, so I checked for that too

***Note: the verification script was generated with AI assistance and then hand verified on multiple machines with and without rocm dependencies installed***
 
```sh
REV=c555305   # nixpkgs revision this was verified against

COMGR=$(nix eval --impure --raw --expr "
  let f = builtins.getFlake \"github:NixOS/nixpkgs/$REV\";
      pkgs = f.legacyPackages.x86_64-linux;
  in pkgs.rocmPackages.rocm-comgr.drvPath")

PATCH=$(nix-store -q --requisites "$COMGR" \
  | grep -E '7002dc04863d38c57cfd2e6fc60a1cf5a613fd8e\.patch\.drv$' | head -1)
[ -n "$PATCH" ] || { echo "fetchpatch drv not found in $COMGR"; exit 9; }
OUT=$(nix-store -q --outputs "$PATCH")

nix-store --realise "$PATCH"     # realise the fetchpatch output via substitution
nix-store --delete "$OUT"        # remove only the FOD output

[ -e "$OUT" ] && { echo "delete failed: $OUT still present"; exit 9; }

nix-store --realise --option substitute false "$PATCH"
```

Expected:

```console
$ nix-store --realise --option substitute false "$PATCH"
trying https://github.com/GZGavinZhao/rocm-llvm-project/commit/7002dc04863d38c57cfd2e6fc60a1cf5a613fd8e.patch
curl: (22) The requested URL returned error: 404
...
error: cannot download 7002dc04863d38c57cfd2e6fc60a1cf5a613fd8e.patch from any mirror
```

With substitution enabled the same derivation succeeds, because the output is still served by `cache.nixos.org`:

```console
$ nix-store --realise "$PATCH"
this path will be fetched (1.0 KiB download, 2.7 KiB unpacked):
  /nix/store/vp7yr45f7jhhjmhhcgr1z83lmr6jkr88-7002dc04863d38c57cfd2e6fc60a1cf5a613fd8e.patch
copying path '/nix/store/vp7yr45f7jhhjmhhcgr1z83lmr6jkr88-7002dc04863d38c57cfd2e6fc60a1cf5a613fd8e.patch' from 'https://cache.nixos.org'...
```

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
The repro below uses `7002dc0`; this log is from a CI run hitting `c7de294`. Both fail identically, so the exact hash does not matter.


resolved derivation: '/nix/store/mbl373nc6wsrf1k9iaz9w2965g9i9vv4-c7de294b0d1d25f277f9d1cbb2c9e09c7600e210.patch.drv' -> '/nix/store/1dhkgkbgiapx2z7f4nklpvxxg28k8bfs-c7de294b0d1d25f277f9d1cbb2c9e09c7600e210.patch.drv'
trying https://github.com/GZGavinZhao/rocm-llvm-project/commit/c7de294b0d1d25f277f9d1cbb2c9e09c7600e210.patch
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Retrying in 1 second. 3 retries left.
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Retrying in 2 seconds. 2 retries left.
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Retrying in 4 seconds. 1 retry left.
curl: (22) The requested URL returned error: 404
error: cannot download c7de294b0d1d25f277f9d1cbb2c9e09c7600e210.patch from any mirror
error: Cannot build '/nix/store/1dhkgkbgiapx2z7f4nklpvxxg28k8bfs-c7de294b0d1d25f277f9d1cbb2c9e09c7600e210.patch.drv'.
       Reason: builder failed with exit code 1.
```

### Additional context

### The patch URLs are dead

`pkgs/development/rocm-modules/{7,10}/{rocm-comgr,llvm}/default.nix` fetch several patches from `github.com/GZGavinZhao/rocm-llvm-project`. Three of those commit hashes no longer resolve. This was last pushed on 2026-07-14 and the commits appear to have been rebased away:

```console
$ for c in 7002dc04863d38c57cfd2e6fc60a1cf5a613fd8e \
           2c1e44fc3eacadcafdd4ada3e3184a092b6f26c5 \
           c7de294b0d1d25f277f9d1cbb2c9e09c7600e210; do
    curl -so /dev/null -w "%{http_code} $c\n" \
      "https://github.com/GZGavinZhao/rocm-llvm-project/commit/$c.patch"
  done
404 7002dc04863d38c57cfd2e6fc60a1cf5a613fd8e
404 2c1e44fc3eacadcafdd4ada3e3184a092b6f26c5
404 c7de294b0d1d25f277f9d1cbb2c9e09c7600e210
```

Call sites (four files, six URLs):

| File | Dead URLs |
| --- | --- |
| `pkgs/development/rocm-modules/7/rocm-comgr/default.nix` | `7002dc0`, `2c1e44f` |
| `pkgs/development/rocm-modules/10/rocm-comgr/default.nix` | `7002dc0`, `2c1e44f` |
| `pkgs/development/rocm-modules/7/llvm/default.nix` | `c7de294` |
| `pkgs/development/rocm-modules/10/llvm/default.nix` | `c7de294` |

All six URLs were introduced by #484792, which added `2c1e44f` and `7002dc0` to `rocm-comgr/default.nix` and `c7de294` to `llvm/default.nix`. #578136 then mirrored the files into `rocm-modules/7/` and `rocm-modules/10/` unchanged. All three hashes are still referenced from `master` today.

### Relation to open PRs

This is not fixed by #598757. That PR drops the `2c1e44f` patch from `rocm-modules/10/rocm-comgr/default.nix` but keeps `7002dc0` there, and does not touch `rocm-modules/7/` at all. After it merges the remaining failures are:

| File | Still-dead URL |
| --- | --- |
| `pkgs/development/rocm-modules/7/rocm-comgr/default.nix` | `7002dc0`, `2c1e44f` |
| `pkgs/development/rocm-modules/10/rocm-comgr/default.nix` | `7002dc0` |
| `pkgs/development/rocm-modules/7/llvm/default.nix:473` | `c7de294` |
| `pkgs/development/rocm-modules/10/llvm/default.nix:473` | `c7de294` |

`rocm-modules/7/` is the set regular `rocmPackages` still points at, so #598757 does not cover the default attribute.



### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.7, NixOS, 27.05 (Axolotl), 27.05.20261201.c555305`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/59pnz1gpkii5dk7yqicznp9b4rxcnp63-source`
```

### Notify maintainers

@lovesegfault @mschwaig @Flakebi @GZGavinZhao @LunNova 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/602137
