From: "ryuheechul" <ryuheechul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pueue is outdated and doesn't build on macOS
Date: Sat, 13 Mar 2021 11:03:17 +0000
Message-ID: <116175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116175
X-GitHub-Login: ryuheechul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: `pueue`

current version: `0.12.0`
desired version: `0.12.1`

###### Notify maintainers

maintainers: @marsam

###### Note for maintainers

Please tag this issue in your PR.

Also my motivation for this issue is not so much for bumping up new version but it's more about build not working on my mac (for both Catalina and Big Sur).

I believe `pueue`'s derivation is here, https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/pueue/default.nix.
When I try to install this package, for example via `nix-shell -p pueue`, It doesn't use a cached one (I assume it was never cached for macOS for some reason), I get a long error that ends with:
```
  = note: ld: framework not found SystemConfiguration
          clang-7: error: linker command failed with exit code 1 (use -v to see invocation)

# I can attach the whole error log if necessary
```
> and maybe this is what happens with build for cache too?

Anyhow, after trying to fix this issue, I began to realize maybe I can compare this one with other Rust package that works, for example, `exa`, which I believe the derivation is here, https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/exa/default.nix.

The notable difference I can see is this kind of line below exist in `exa` but not in `pueue`. So I have a feeling that something similar must be done to make it work for macOS.

https://github.com/NixOS/nixpkgs/blob/4f841cba8409fa642294069c355ee12abf8c3398/pkgs/tools/misc/exa/default.nix#L20

And in `/pkgs/top-level/all-packages.nix`, I can see:

https://github.com/NixOS/nixpkgs/blob/cf0dd74db3d462bbbe80c46930ae17d1eb94cf9c/pkgs/top-level/all-packages.nix#L4111-L4113

and:

https://github.com/NixOS/nixpkgs/blob/cf0dd74db3d462bbbe80c46930ae17d1eb94cf9c/pkgs/top-level/all-packages.nix#L2783

Therefore I believe it should also be something like this:
```nix
pueue = callPackage ../applications/misc/pueue {
  inherit (darwin.apple_sdk.frameworks) SystemConfiguration;
}
```
Unfortunately I don't have much knowledges of how these things all work in a clear level nor the experience of building them, so I avoid creating premature PR and instead leaving this issue for now hoping it can be picked and I can also learn by watching.

If anything what I said is not clear, feel free to let me know!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116175
