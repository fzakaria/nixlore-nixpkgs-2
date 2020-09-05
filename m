From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Eval of nixpkgs fails (flakes)
Date: Sat, 05 Sep 2020 02:16:50 +0000
Message-ID: <97176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97176
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix build` works as expected, but its equivalent `nix eval` fails to bootstrap stdenv, and ends up calling the `boot.nix` version of fetchurl, or so it seems. The bug reporter solely uses flakes.

Here's the output, but it can also complain of being called with `recursiveHash` on the bug reporter's more experimental branch.
```sh
error: --- TypeError ------------------------------------------------------------------------------------------------------------------------------------------------- nix
at: (17:2) in file: /nix/store/5b6nw63bh73adkvijf8734q062cmd815-source/pkgs/build-support/fetchzip/default.nix

    16| 
    17| (fetchurl ({
      |  ^
    18|   inherit name;

anonymous function at /nix/store/5b6nw63bh73adkvijf8734q062cmd815-source/pkgs/build-support/fetchurl/boot.nix:5:1 called with unexpected argument 'postFetch'
```

This is on:
- nix v3.0
- nixpkgs commit 4f157f45f5d9023ae67622bcc7cfd77574796b9c   (few days old master)
The bug was also apparent prior, when the bug reporter was on nix's flake branch and older nixpkgs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97176
