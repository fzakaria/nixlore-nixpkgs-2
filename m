From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cross compile splicing should be preserved in .override, .overrideAttrs, .withPackages, etc
Date: Wed, 04 Aug 2021 11:52:55 +0000
Message-ID: <132651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132651
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

>> Isn't `inherit (buildPackages) boost-build;` effectively implied when you're only using it in `nativeBuildInputs`?
>
> Yes, but since we `override` the `boost-build` derivation later, the splicing magic won't be able to process it and pass it through as is.

There's no good reason for this not to work automatically.

### Steps To Reproduce
Steps to reproduce the behavior:

1. Apply my suggestion here https://github.com/NixOS/nixpkgs/pull/132597#discussion_r682456483
2. Cross compile fails

### Expected behavior

It should just work. I don't know if this is possible fundamentally, because packages in the lexical closure of `f` in `.override f` may need different treatment depending on which spliced variation it is applied to.

`.override` is the domain of `callPackage`, which is also responsible for splicing. This one may be relatively easy to write.

`.overrideAttrs` needs a bit more work. Ideally we can support any [public] attribute(https://github.com/NixOS/nixpkgs/pull/119942#issuecomment-889049698) that produces new derivations, like `withPackages`. This may require some cooperation from derivation authors, to give the opportunity to override the results.

Idea:

 - The splicing logic uses `.overrideAttrs` instead of `//`
 - The splicing logic sets/overrides more attributes that can be used by the original package to support splicing in attributes like `withPackages`. I haven't figured out the details of this, but it will probably involve calling the same attribute as the argument to a higher-order function provided by the splicing logic.
 - The original derivation can use https://github.com/NixOS/nixpkgs/pull/119942 to access `self`, which includes attributes from future overrides, such as the one(s) suggested earlier in this list.

### Screenshots

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132651
