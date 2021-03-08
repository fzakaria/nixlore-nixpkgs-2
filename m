From: "logan12358" <logan12358@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git.sr.hut archive hashes have changed
Date: Mon, 08 Mar 2021 10:19:08 +0000
Message-ID: <115397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115397
X-GitHub-Login: logan12358
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Sources from archives from https://git.sr.ht fail to download with hash mismatches.

**To Reproduce**
```
$ git checkout nixpkgs-unstable # I'm at a2b0ea6865b
$ nix build --option substitute false .#wev.src
error: --- Error --- nix-daemon
hash mismatch in fixed-output derivation '/nix/store/z2i6fs4n9gz37b20l3b146rrjwjcrxqm-1.0.0.tar.gz.drv':
  specified: sha256-bwBN7fP1zhDS/jzSM9WZEnVtigrwISFBWNbsVNZsnW4=
     got:    sha256-YTod8aSHnVDOcgI94UqvBb4ub1E0boSmn1D8bYUCu/Q=
```

**Expected behavior**
The hash should match and the source should download.

**Additional context**
It sounds like [the production Sourcehut instance upgraded last month](https://todo.sr.ht/~sircmpwn/git.sr.ht/232#event-71523), causing changes to all generated archives (to come in-line with GNU gzip).

I've determined some packages which this affects (listed in "Maintainer information") by `grep -r 'git.sr.ht'`.

I'm happy to have a go making a PR for all of these packages with the following process:
1. Retrieve archive from cache (by `nix build` with subsituters)
2. Retrieve archive from git.sr.ht
3. Decompress both and confirm tar files are identical
4. Update hash according to newly retrieved archive

But if there's a better process, please let me know :)

**Notify maintainers**
@tadeokondrak 
@fgaz 
@sikmir 
@primeos 
@berbiche 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.10, NixOS, 21.03.20210125.891f607 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - channels(root): `"nixos-20.03.2015.e7752db2fb6, nixos-unstable-20.09pre227577.135073a87b7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- aerc
- castor
- asuka
- scdoc
- wlsunset
- wev
- wshowkeys
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115397
