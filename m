From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Create a lib/derivation-utils.nix (and move fake hashes there)
Date: Mon, 21 Sep 2020 20:38:50 +0000
Message-ID: <98422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98422
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Currently `lib.fakeSha256` and `lib.fakeHash` or located in [`lib/deprecated.nix`](https://github.com/NixOS/nixpkgs/blob/4e1f8e4e3193cdde8f95c974502f0a31b9b3b74f/lib/deprecated.nix#L274).
They were originally going to be located in `lib/trivial.nix` but were moved here because they're a useful hack https://github.com/NixOS/nixpkgs/pull/53754#issuecomment-453140796. Though I believe this isn't the right place for these strings at all, and this is also an opportunity to create a better place for many other derivation related utility functions like: 
```
 lib.isDerivation, lib.toDerivation, lib.getOutput (all the output specific functions) recurseIntoAttrs
 lib.getName lib.getVersion sanitizeDerivationName
```

probably many more.

This was @Infinisil idea from #nixos-dev (starts at https://logs.nix.samueldr.com/nixos-dev/2020-09-21#4007090;)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98422
