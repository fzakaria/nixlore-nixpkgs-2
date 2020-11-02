From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tarball: packages.json is missing a couple thousand packages
Date: Mon, 02 Nov 2020 17:49:31 +0000
Message-ID: <102508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102508
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

The packages.json inside the tarball contains a list of packages in Nixpkgs.

However, this JSON is missing a bunch of packages only contained in sub-package-sets; most notably ~5000 emacsPackages, ~4000 texlive packages and a whole bunch of smaller package sets.
Also see: https://github.com/repology/repology-rules/issues/396

Since, countrary to most other repositories, we're not a flat list but rather a nested set and also contain functions and other non-packages, generating a flat list of packages is a non-trivial task. We have a [script](https://github.com/NixOS/nixpkgs/blob/1955ef11c937f731bb744307a553c7b866253d6c/pkgs/top-level/make-tarball.nix#L103) for this task but it only recurses into haskellPackages and rPackages currently.

[The new NixOS search](https://github.com/nixos/nixos-search) have adapted this script and made it recurse [into a few more sets](https://github.com/NixOS/nixos-search/blob/c420d058156320d7bd80194cac1a0770fd10f10d/scripts/packages-config.nix) which should be nearly all packages users might want to search for.
We should at least port this back to Nixpkgs.

As this JSON isn't used for our package search anymore but rather academic purposes like Repology, I think including *all* named packages available to the user in Nixpkgs might not be a bad idea.
So, I went at it the other way around and started with all attrsets at the top-level and stripped away all the things that aren't package sets, are a copy of the top-level set or can't be evaluated:

https://github.com/NixOS/nixpkgs/issues/102509

**Notify maintainers**

cc Marketing Team as the list in my local JSON went from 63341 to 71370 and 98640 packages long respectively and I'm sure such large numbers would look nice on Repology and the homepage. ;)

This also means that we're now larger than the AUR, possibly even larger than AUR + Arch repos combined. :)

@edolstra @garbas @samueldr

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102508
