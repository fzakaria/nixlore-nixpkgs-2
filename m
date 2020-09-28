From: "nathan-at-least" <nathan-at-least@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs docs for fetchzip don't explain how the hash is calculated.
Date: Mon, 28 Sep 2020 02:42:05 +0000
Message-ID: <98981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98981
X-GitHub-Login: nathan-at-least
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

After reading https://nixos.org/manual/nixpkgs/stable/#chap-pkgs-fetchers I could not tell that `fetchurl` and `fetchzip` would require different hashes for the same tarball.

In particular the docs say "The main difference between fetchurl and fetchzip is in how they store the contents." so it sounds like all other details (urls, hashes, etc…) remain identical.

After talking in irc, I realize now that the hash must be over the expanded contents for fetchzip. Also, that makes sense if all fixed output derivations always hash directly over outputs, but as a newcomer reading these docs I didn't realize that.

**To Reproduce**

Point a newcomer to nix at those docs and ask if the hash needs to be the same or different for `fetchurl` vs `fetchzip`. ;-)

**Expected behavior**

The `fetchzip` docs should change from saying

> The main difference between fetchurl and fetchzip is in how they store the contents.

-to something like:

> The main difference between fetchurl and fetchzip is in how they store the contents. Since fixed output hashes are always cover the output, the `sha256` attr for these two will be different for the same archive.

**Additional context**

Note a tangential use case issue for my case: I need external reviewers who don't know much at all about nix to verify that the nix build is fetching the same pinned archives as our production build system. Thus, they must compare the hashes match. Therefore I cannot use `fetchzip` which uses a nix-specific hashing algorithm, and instead I have to use `fetchurl` (which uses a scheme common to many open source build/packaging systems) and then make a trivial "untar" builder.

**Notify maintainers**

**Metadata**
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-112-generic, Ubuntu, 18.04.4 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(n): `"nixpkgs-21.03pre243353.6d4b93323e7"`
 - nixpkgs: `/home/n/.nix-defexpr/channels/nixpkgs`

```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98981
