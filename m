From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git immediately dies on aarch64-darwin
Date: Thu, 07 Aug 2025 00:44:08 +0000
Message-ID: <208951.c3162042670@nixpkgs.nixlore.dev>
In-Reply-To: <208951@nixpkgs.nixlore.dev>
References: <208951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208951#issuecomment-3162042670
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is happening again with `gitFull` on current nixos-unstable branch (5b09dc45f24cf32316283e62aec81ffee3c3e376). I’ve reopened this, but I can open a new issue if that’s preferred.

```
nix build --no-link /nix/store/h4qkiw2ba16b3yi12kv3ricqg4h7mk8b-git-with-svn-2.50.1
codesign -vv /nix/store/h4qkiw2ba16b3yi12kv3ricqg4h7mk8b-git-with-svn-2.50.1/bin/git
```

gives

```
/nix/store/h4qkiw2ba16b3yi12kv3ricqg4h7mk8b-git-with-svn-2.50.1/bin/git: invalid signature (code or signature have been modified)
In architecture: arm6
```

This is not a local issue, and I have reproduced it on two separate machines and a VM. Further, extracting the nar itself shows the same problem:

```
wget https://cache.nixos.org/"$(curl https://cache.nixos.org/h4qkiw2ba16b3yi12kv3ricqg4h7mk8b.narinfo | grep URL: | cut -d' ' -f2)"
unxz 11bq6s9cbn2m1qkpjndmaq3d7fmg0846m8265hb9ih7j1hzkhc1x.nar.xz
nix nar cat ./11bq6s9cbn2m1qkpjndmaq3d7fmg0846m8265hb9ih7j1hzkhc1x.nar /bin/git > git
codesign -vv git
```

gives again

```
git: invalid signature (code or signature have been modified)
In architecture: arm6
```

As such, it is unsurprising that attempting `nix store repair` (mentioned in a comment above) doesn’t help.

Surprisingly, `nix-build -A gitFull --check --keep-failed` and then `codesign -vv /nix/store/h4qkiw2ba16b3yi12kv3ricqg4h7mk8b-git-with-svn-2.50.1.check/bin/git` shows invalid signature. However, the build is non-deterministic and `cmp /nix/store/h4qkiw2ba16b3yi12kv3ricqg4h7mk8b-git-with-svn-2.50.1{,.check}/bin/git` shows they differ. Rebuilding multiple times gives the same. Perhaps even more surprisingly, making a trivial change to the derivation (e.g. add a blank line in `postInstall`—but add it in one conditional for gitFull only to avoid more rebuilds) produces a `bin/git` with a valid code signature! This is also consistent.

My local Nix config has `auto-optimise-store = false`.

The linked issue above (https://github.com/NixOS/nixpkgs/issues/208951) suggests this may not be Git-specific.
