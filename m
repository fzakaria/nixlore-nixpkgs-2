From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/4]_stdenv.mkDerivation:_Support_argument_being_a_fixed?= =?utf-8?q?-point_function_(self:_{_=E2=80=A6_})_instead_of_rec_{_?= =?utf-8?q?=E2=80=A6_}?=
Date: Wed, 29 Jul 2020 22:33:49 +0000
Message-ID: <94198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94198
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This came out of https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293/6?u=lilyball as a proposed way to avoid using `rec { … }` with `mkDerivation`. The problem with `rec { … }` is it makes it harder to override, as any reference to an attribute from the set needs to be overridden. In particular, `version` tends to be re-used, requiring overriding it in multiple places, especially in the URLs given to `src` fetchers.

The approach taken here is to have `mkDerivation` detect if it's given a function instead of an attrset, and if it is a function, then it makes that function into a fixed point, calling it with a `self` value that's the fully-evaluated arguments (not the result of `mkDerivation`, just the arguments given to it). Switching to this style produces no changes in the resulting derivation, so it causes no rebuilds. But what it does is make `overrideAttrs` easier. Instead of saying
```nix
hello.overrideAttrs (super: {
  version = "2.9";
  src = fetchurl {
    url = "mirror://gnu/hello/hello-2.9.tar.gz";
    sha256 = "19qy37gkasc4csb1d3bdiz9snn8mir2p3aj0jgzmfv0r2hi7mfzc";
  };
  meta = super.meta // {
    changelog = "https://git.savannah.gnu.org/cgit/hello.git/plain/NEWS?h=v2.9";
  };
})
```
you can now write
```nix
hello.overrideAttrs (super: {
  version = "2.9";
  src = super.src.overrideAttrs (_: {
    outputHash = "19qy37gkasc4csb1d3bdiz9snn8mir2p3aj0jgzmfv0r2hi7mfzc";
  });
})
```
(sadly none of the fetchers I looked at, including `fetchurl`, allow you to override the arguments given to them directly, but overriding `outputHash` works for all the fetchers I inspected (`fetchurl`, `fetchFromGitHub`, and `fetchzip`)).

As a second step, this PR also updates `overrideAttrs` to support its argument as either `super: { … )}` or `self: super: { … }`, in case the `overrideAttrs` expects that it might be further customized and wants to introduce its own self-referential values.

This works by passing the `super` value to the argument and checking if it gets a function back; if so, it re-calls the argument with `self super` instead. I chose this approach because any existing `overrideAttrs` expects just `super` and must return an attrset, so if we get a function then it must be the new approach.

I also updated the stdenv adapters, though I haven't actually tested them.

### TODO

- [ ] Update [documentation on `stdenv.mkDerivation`](https://nixos.org/nixpkgs/manual/#sec-using-stdenv).
- [ ] Update [documentation on `overrideAttrs`](https://nixos.org/nixpkgs/manual/#sec-pkg-overrideAttrs).
- [ ] Go over all packages I maintain and convert any that use `rec { … }` to this new style.
- [ ] Determine if this impacts performance at all.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/94198
base-commit: 5ad1cdafe15d4ea79ae6abcddc360dd2de35b44e
