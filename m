From: "jshholland" <jshholland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sublime-music fails to build: no matching distribution for python-Levenshtein
Date: Tue, 24 Jan 2023 12:39:07 +0000
Message-ID: <212420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212420
X-GitHub-Login: jshholland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build *sublime-music*

### Build log
Just the error:
```
Executing pipInstallPhase
/build/source/dist /build/source
Processing ./sublime_music-0.11.16-py3-none-any.whl
Requirement already satisfied: requests<3.0.0,>=2.24.0 in /nix/store/j865yfw6g27kdsc5jai8w2vl6j46k15i-python3.10-requests-2.28.1/lib/python3.10/site-packages (from sublime-music==0.11.16) (2.28.1)
Requirement already satisfied: peewee<4.0.0,>=3.13.3 in /nix/store/55dgkskz9yqkrlpgvvdmbhpk84qfwgbi-python3.10-peewee-3.15.4/lib/python3.10/site-packages (from sublime-music==0.11.16) (3.15.4)
Requirement already satisfied: PyGObject<4.0.0,>=3.38.0 in /nix/store/xkfrk4sgaqc4c1a1s106apx3r0dkwzm9-python3.10-pygobject-3.42.2/lib/python3.10/site-packages (from sublime-music==0.11.16) (3.42.2)
Requirement already satisfied: python-dateutil<3.0.0,>=2.8.1 in /nix/store/h8qnwa0hzrblmr262b0d1qixi0x63ahi-python3.10-python-dateutil-2.8.2/lib/python3.10/site-packages (from sublime-music==0.11.16) (2.8.2)
ERROR: Could not find a version that satisfies the requirement python-Levenshtein<0.13.0,>=0.12.0 (from sublime-music) (from versions: none)
ERROR: No matching distribution found for python-Levenshtein<0.13.0,>=0.12.0
```
Full log: https://gist.github.com/jshholland/680d93d440d573978ec36d9197aa4778

### Additional context
Add any other context about the problem here.
Built OK as of rev c07552f6f7d4eead7806645ec03f7f1eb71ba6bd. I tried bisecting but too many commits required me to build multiple versions of LLVM/GHC/god knows what else. I also tried applying @dotlambda's patch from https://github.com/sublime-music/sublime-music/pull/370 but that didn't change the error.

### Notify maintainers

@albakham @sumnerevans

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/rmhwi0jcya8f87gzk2jjdwv4hifmmbb4-nix-info
copying path '/nix/store/rmhwi0jcya8f87gzk2jjdwv4hifmmbb4-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.3, NixOS, 23.05 (Stoat)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos-21.11pre295280.fa0326ce523"`
 - channels(josh): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/212420
