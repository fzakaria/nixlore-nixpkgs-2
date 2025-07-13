From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lld_14 with clang_14 cannot use libstdc++.so.6: cannot open shared object file: No such file or directory
Date: Sun, 13 Jul 2025 16:47:54 +0000
Message-ID: <215260.c3067161637@nixpkgs.nixlore.dev>
In-Reply-To: <215260@nixpkgs.nixlore.dev>
References: <215260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215260#issuecomment-3067161637
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Solution

For others that got this error when trying to link with `lld` during Nix/NixOS builds:

```
libstdc++.so.6: cannot open shared object file: No such file or directory
```

You need to use `llvmPackages.bintools`, NOT `pkgs.lld` or `llvmPackages.lld`. **Use this:**

```nix
nativeBuildInputs = [
  # provides `lld`; do NOT use `pkgs.lld` or `llvmPackages.lld` as those is not wrapped, and will cause error
  #     libstdc++.so.6: cannot open shared object file: No such file or directory
  # See https://github.com/NixOS/nixpkgs/issues/215260#issuecomment-3067161637
  llvmPackages.bintools
];
```

Found via:

* https://github.com/NixOS/nixpkgs/issues/242816 (that issue description points it out)
  * https://matklad.github.io/2022/03/14/rpath-or-why-lld-doesnt-work-on-nixos.html
    > turns out there’s more than one lld on NixOS. There’s `pkgs.lld`, the thing I have been using in the post. And then there’s `pkgs.llvmPackages.bintools` package, which also contains lld. And that version is actually wrapped into an rpath-setting shell script, the same way `ld` is. 

---

* For `mold`:
  Use `pkgs.mold-wrapped`, which makes correct wrapping, see
  * https://github.com/NixOS/nixpkgs/pull/257158
  * I had previously suggested to use `pkgs.stdenvAdapters.useMoldLinker` but I no longer recommend that, because that hacks mold in with [`NIX_CFLAGS_LINK`](https://github.com/NixOS/nixpkgs/commit/299a7bd35e552fe6e444096658d7e9ebafb038af#diff-cea9c91ed8344102b5d5fbf28eae400b8182d3b51d718f88345de8c7a187165fR210) which is invisible to and unoverridable by build tools, e.g. setting `CC_LD=lld` in `meson` will have no effect if `useMoldLinker` is in effect.
