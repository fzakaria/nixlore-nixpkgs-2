From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dconf2nix: 0.0.8 -> 0.0.8
Date: Mon, 06 Dec 2021 17:14:49 +0000
Message-ID: <148830.c986980985@nixpkgs.nixlore.dev>
In-Reply-To: <148830@nixpkgs.nixlore.dev>
References: <148830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148830#issuecomment-986980985
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm indeed, the `update.sh` script stopped working correctly. The hashes are correct but the version number is not updated, probably related to some changes in `nix-prefetch-git` or underlying functions.

This is as far as I got running `cabal2nix` manually:

```shell
$ cabal2nix --revision "v0.0.9" "http://github.com/gvolpe/dconf2nix.git"              cabal2nix curl jq nix-prefetch-git
[0.2 MiB DL]
unpacking...
[0.2 MiB DL]tar: This does not look like a tar archive
tar: Skipping to next header
tar: Exiting with failure status due to previous errors
[0.2 MiB DL]
error: program 'tar' failed with exit code 2
Initialized empty Git repository in /run/user/1000/git-checkout-tmp-tFPEAwTL/dconf2nix/.git/
warning: redirecting to https://github.com/gvolpe/dconf2nix.git/
remote: Enumerating objects: 55, done.
remote: Counting objects: 100% (55/55), done.
remote: Compressing objects: 100% (50/50), done.
remote: Total 55 (delta 0), reused 26 (delta 0), pack-reused 0
Unpacking objects: 100% (55/55), 117.16 KiB | 1.67 MiB/s, done.
From http://github.com/gvolpe/dconf2nix
 * tag               v0.0.9     -> FETCH_HEAD
Switched to a new branch 'fetchgit'
removing `.git'...

git revision is 7aea3b548f446702897c04cb6766448ca31b609b
path is /nix/store/230gsvcdm0dvkyzfb1fgpg8lnpmwg5yx-dconf2nix
git human-readable version is -- none --
Commit date is 2021-10-15 14:06:05 +0200
hash is 0svckx9xwfz0idy7wav0hmh5n0vnc63dysg46w7mpm8r7rdxxk8q
{ mkDerivation, base, containers, fetchgit, hedgehog, lib
, optparse-applicative, parsec, template-haskell, text
}:
mkDerivation {
  pname = "dconf2nix";
  version = "0.0.8";
  src = fetchgit {
    url = "http://github.com/gvolpe/dconf2nix.git";
    sha256 = "0svckx9xwfz0idy7wav0hmh5n0vnc63dysg46w7mpm8r7rdxxk8q";
    rev = "7aea3b548f446702897c04cb6766448ca31b609b";
    fetchSubmodules = true;
  };
  isLibrary = true;
  isExecutable = true;
  libraryHaskellDepends = [
    base containers optparse-applicative parsec text
  ];
  executableHaskellDepends = [ base ];
  testHaskellDepends = [
    base containers hedgehog parsec template-haskell text
  ];
  description = "Convert dconf files to Nix, as expected by Home Manager";
  license = lib.licenses.asl20;
}
```

Notice the **git human-readable version is -- none --** part, which seems to come from `nix-prefetch-git`:

```shell
$ nix-prefetch-git "https://github.com/gvolpe/dconf2nix.git"                         nix-prefetch-git
Initialized empty Git repository in /run/user/1000/git-checkout-tmp-HK6UgajU/dconf2nix/.git/
remote: Enumerating objects: 55, done.
remote: Counting objects: 100% (55/55), done.
remote: Compressing objects: 100% (50/50), done.
remote: Total 55 (delta 0), reused 26 (delta 0), pack-reused 0
Unpacking objects: 100% (55/55), 117.16 KiB | 1.67 MiB/s, done.
From https://github.com/gvolpe/dconf2nix
 * branch            HEAD       -> FETCH_HEAD
Switched to a new branch 'fetchgit'
removing `.git'...

git revision is 7aea3b548f446702897c04cb6766448ca31b609b
path is /nix/store/230gsvcdm0dvkyzfb1fgpg8lnpmwg5yx-dconf2nix
git human-readable version is -- none --
Commit date is 2021-10-15 14:06:05 +0200
hash is 0svckx9xwfz0idy7wav0hmh5n0vnc63dysg46w7mpm8r7rdxxk8q
{
  "url": "https://github.com/gvolpe/dconf2nix.git",
  "rev": "7aea3b548f446702897c04cb6766448ca31b609b",
  "date": "2021-10-15T14:06:05+02:00",
  "path": "/nix/store/230gsvcdm0dvkyzfb1fgpg8lnpmwg5yx-dconf2nix",
  "sha256": "0svckx9xwfz0idy7wav0hmh5n0vnc63dysg46w7mpm8r7rdxxk8q",
  "fetchLFS": false,
  "fetchSubmodules": false,
  "deepClone": false,
  "leaveDotGit": false
}
```

---

FWIW this script was a copy of the [spago script](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/purescript/spago/update.sh), but that one seems to still work. Could it be because `dconf2nix` creates tags with a `v` prefix and `spago` doesn't? I don't know.

I can dig in a bit more in the next few days and see if I can figure it out but if you or someone else knows what the issue might be, I'd appreciate any help.
