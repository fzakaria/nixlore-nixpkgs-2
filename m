From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $SOURCE_DATE_EPOCH is always 1 if `src=` points to a local directory
Date: Wed, 10 Feb 2021 19:50:40 +0000
Message-ID: <112595.c776971884@nixpkgs.nixlore.dev>
In-Reply-To: <112595@nixpkgs.nixlore.dev>
References: <112595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112595#issuecomment-776971884
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That will not work in sandbox and in remote builds.

Not a showstopper at all: the whole tarballDir might be implemented in C++ as builtins.tarballDir (next to builtins.readDir). And it does not work in sandbox and in remote builds, simple because it works when nix-instantiate works, before nix-build with sandboxes and remote builds.

But it is implementation details, even src=./dev/dir is just a special case, not the keypoint of the problem, and can be removed from consideration if it is so confusing per se. The problem can be shown without src=./dev/dir at all: the two cases (preserving and erasing timestamps) can be shown on fetchurl vs. fetchgit as examples.

Both build types are reproducible, but they are different: in the first $SOURCE_DATE_EPOCH works and there are no problem with pre-1980 dates, in the second $SOURCE_DATE_EPOCH is always "1" and file timestamps are always in 1970 causing problems with Python, with browser caching etc.

Do we really need both?

I would keep only the first (postulating that filetimes are important part of the sources and thus unpacked sources should not be stored in Nix Store - (I also think that it would improve the Nix Store performance, as millions of small files are slow to chmod, chown, reset timestamps, calculate sha, deduplicate, delete ...))
