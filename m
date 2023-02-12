From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `callPackage` priority inversion
Date: Sun, 12 Feb 2023 23:22:56 +0000
Message-ID: <216083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216083
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When using `callPackage` on a package (ie function) with default arguments, default arguments from the callsite scope are ignored.  This is the opposite of the useful priority; the relationship between callsites and functions many-to-one (many callsites to one function) except in the pathological case of functions that are never called or called only once.

Obviously at this point the default can't be changed, but it would be nice to let new uses of `callPackage` opt-in to the more obvious priority.

I think the Tvix people ran into this oddity.

### Steps To Reproduce
Steps to reproduce the behavior:

Use `nix eval` on this:
```
let lib = import <nixpkgs/lib>;
    func = { arg ? "from-function-def" }: "arg is ${arg}";
in

(lib.makeScope lib.callPackageWith (self:
  let inherit (self) callPackage; in {
    example =
      { arg ? "from-call-site" }:
      callPackage func {};
})).example {}
```
### Resulting behavior
```
"arg is from-function-def"
```
### ~Expected~Desired behavior
```
"arg is from-call-site"
```
### Other Notes

Encountered during rebase of #209870 [here](https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1427150322).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216083
