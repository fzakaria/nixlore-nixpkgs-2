From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/21] gcc: deduplicate version expressions
Date: Thu, 17 Aug 2023 08:55:52 +0000
Message-ID: <249707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249707
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This PR combines our 10 copy-pasted-but-slightly-different gcc expressions into a single Nix expression which uses conditionals where necessary.  It reduces the size of our GCC expression *by 64%* -- from over 5,000 lines of Nix code to under 2,000.

Prior to this PR, making any kind of change uniformly across all versions of GCC was either impossible or extremely error-prone.

This (mostly) completes the work begun in https://github.com/NixOS/nixpkgs/pull/243607

This PR causes no change in eval -- all `gcc` packages have the same `drvPath` after it as they did before:

```
$ nix-instantiate . -A gcc48 -A gcc49 -A gcc6 -A gcc7 -A gcc8 -A gcc9 -A gcc10 -A gcc11 -A gcc12 -A gcc13
/nix/store/1y7jfw7siqlkz6lnjgl20y54q1bm4v9j-gcc-wrapper-4.8.5.drv
/nix/store/sz8pywyyxxdl42l3pd8kj3wyzfwpr1fm-gcc-wrapper-4.9.4.drv
/nix/store/3q7k9c694c8bcdpdiq4q8z64cr7xjv3d-gcc-wrapper-6.5.0.drv
/nix/store/dbdn4fy29bb86wpm7xsbjsvy27fi7byz-gcc-wrapper-7.5.0.drv
/nix/store/qcih34x7kvs3w0njfmc8k7f9i0hl3fnz-gcc-wrapper-8.5.0.drv
/nix/store/w98c0lzlc774sny2f9ff477mwa3zk4f4-gcc-wrapper-9.5.0.drv
/nix/store/cvq5ghz01az3kl5i7bb2nmiia23ayy16-gcc-wrapper-10.5.0.drv
/nix/store/4b3w1l9fx1398w8m1nwq5p89ri519yqw-gcc-wrapper-11.4.0.drv
/nix/store/bcgvf0frnxj0qxhi04f0f13dkd9naxk7-gcc-wrapper-12.3.0.drv
/nix/store/n3k4pmvv9079j91w9b5slr3nicc6fdlw-gcc-wrapper-13.2.0.drv

```

The `patches/default.nix` expression is more complicated than necessary because it *preserves the order of the patches exactly*.  A follow-up PR will greatly simplify that file, but that follow-up PR won't preserve `drvPath`s like this one does.  Likewise, the `fixing the GLIBC_DYNAMIC_LINKER...` part of `postPatch` will be made massively simpler by not worrying about keeping all the whitespace exactly the same.

## Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/249707
base-commit: 885cbecd757863984dcbf54d28ecbaaea9fd5cf5
