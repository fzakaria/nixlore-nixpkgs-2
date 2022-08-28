From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] find-tarballs.nix: Include patches
Date: Sun, 28 Aug 2022 13:01:54 +0000
Message-ID: <188626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188626
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

I'd like to be able to download all sources files required to build a package while being offline, but also check upstream is reachable.

We can currently have `find-tarballs.nix` to obtain a list of urls / hash / name for all distfiles of a given packages, but it's skipping patches files defined with `fetchpatch`. This is so because they have a "postFetch" attribute containing a script that must be run on the downloaded file to sanitize it, the file hash corresponds to the sanitized output.

I'm proposing to include the patches files to the list and to add an attribute `isPatch` to the result which can be used to differentiate between patches and non-patches. The other commit in the PR include changes to find-tarballs.nix consumer copy-tarballs.nix by adding the code to skip patches files because this would require some work to support them.

This fixes https://github.com/NixOS/nixpkgs/issues/186831

With this change, it's now possible to download all sources for a package by iterating over the json output of find-tarballs, and using nix-instantiate to either call fetchurl or fetchpatch.

Here is a sample of Perl code I'm using
```perl
    if ($val->{isPatch}) {
        $return = `nix-instantiate '<nixpkgs>' -A fetchpatch --argstr url "$val->{url}" --argstr name "$val->{name}" --argstr sha256 "$val->{hash}"`;
        print $return;
    } else {
        $return = `nix-instantiate '<nixpkgs>' -A fetchurl --argstr url "$val->{url}" --argstr sha256 "$val->{hash}"`;
        print $return;
    }
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/188626
base-commit: 0b36375f7f6744b59057f170ef1cb27f535aeb2c
