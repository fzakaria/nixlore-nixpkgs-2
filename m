From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/attrsets: add mapAttrByPath function
Date: Sun, 14 Nov 2021 16:08:47 +0000
Message-ID: <145952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145952
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Currently, nixpkgs has no easy and reliable way to modify an attribute in deeply nested attribute sets. Needing to do this used to be somewhat rare, but progressively more packages have been moved into subattributes from the top-level in nixpkgs, requiring either silly dances of repetitive updating of multiple levels of attribute sets or abuse of recursiveUpdate to override them.

This PR adds a function to the library that makes changing a value deep in a nested attribute set easy.

The naive way, employing just `//`, (usage illustrated in this example) is highly repetitive and prone to mistakes.
```
 linuxKernel = super.linuxKernel // {
    kernels = super.linuxKernel.kernels // {
      linux_testing_bcachefs = super.linuxKernel.kernels.linux_testing_bcachefs.override ...;
    };
  };
```
`recursiveUpdate` can be used together with `setAttrByPath` to avoid this repetition, but will recurse into derivations and merge the derivation to be overriden and the new one. Most of the time this works out, but it's not just the wrong thing to do, but can also lead to hard-to-debug issues when attributes are supposed to be removed by overriding, and fails silently if the attribute that the user actually wants to change is (re)moved.
`recursiveUpdateUntil` can be made to check the path and prevent the first problem, but requires stating the path a second time for that.
Either of them will require stating the path an extra time if the old value is to be reused in some way (but conveniently solving the second problem), meaning if it is to be mapped (like is common in overlays) - so three times total for the correct case with `recursiveUpdateUntil` - which even when factored out starts to get very unwieldy:
```
linuxKernel = let path = [ "kernels" "linux_testing_bcachefs" ];
  in recursiveUpdateUntil (p: l: r: p == path) super.linuxKernel (setAttrByPath path ((getAttrFromPath path super.linuxKernel).override ...))
```
Finally, `mapAttrsRecursiveCond` seems relevant at first sight (the non-`Cond` version recurses into attribute sets and thus does not let us replace them), but the conditional only has access to the value and not the path, so it does not let us select based on that.

Using the new function, the example would look like this:
```
linuxKernel = mapAttrByPath [ "kernels" "linux_testing_bcachefs" ] super.linuxKernel (old: old.override ...) 
```
###### Things done

- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/145952
base-commit: 8c20fed573738cb63eee18e209100507565a65a1
