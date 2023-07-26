From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] File set combinators base: `lib.fileset.toSource`
Date: Wed, 26 Jul 2023 23:40:20 +0000
Message-ID: <245623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245623
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This is the first PR split off from the more complete [file set combinators PR](https://github.com/NixOS/nixpkgs/pull/222981), in order to make it easier to incrementally review and merge it. This PR implements a severely limited interface, only containing a single new function:
```nix
# Imports ./. into the store, only including files under ./some/path
lib.fileset.toSource {
  root = ./.;
  fileset = ./some/path;
}
```
Despite that, it's kind of neat how even this simple filtering was previously rather tricky to implement using `lib.sources` filters, and simple mistakes can break it:

How to do it without this function
Edit: Actually it occurred to me that this might have a mistake, iirc something relating to the filesystem root.
```nix
{
  functionBased =
    let
      # The toString and extra "/" is necessary!
      subpath = toString ./some/path + "/";
    in
    lib.cleanSourceWith {
      src = ./.;
      filter = path: type:
        lib.strings.hasPrefix path subpath || lib.strings.hasPrefix subpath path;
    };

  regexBased = lib.sourceByRegex ./. [
    "some"
    "some/path"
    "some/path/.*"
  ];
}
```
This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

###### Things done
- [x] Implementation
  - [x] Tested
  - [x] Commented
  - [x] Benchmarked
- [x] Contributor documentation
  - [x] Design document
- [x] User documentation
  - [x] Function reference
  - [x] General library documentation

---
GitHub: https://github.com/NixOS/nixpkgs/pull/245623
base-commit: 9870f334cbf2f822d273eba1cd05ef061d21d46a
