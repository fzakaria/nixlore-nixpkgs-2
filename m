From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $SOURCE_DATE_EPOCH is always 1 if `src=` points to a local directory
Date: Wed, 10 Feb 2021 18:24:40 +0000
Message-ID: <112595.c776915570@nixpkgs.nixlore.dev>
In-Reply-To: <112595@nixpkgs.nixlore.dev>
References: <112595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112595#issuecomment-776915570
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kvtb It is not the `src` that puts things into the nix store. It happens whenever you are trying to interpolate the path object (in this case `./dev/directory`) into a string or derivation.

I see, but "interpolation of path object" is not mandatory. The `src` does not have to be transferred via Nix Store or NAR archives.

For example:
* my hacky `tarballDir` does not do that
* `fetchFromGitHub` might refrain from unpacking
* `fetchgit` might produce `.tar` too,  ...

There is at least one alternative: to keep sources in tarballs, so they can transit via Nix Store or NAR without losing timestamps.

I cannot accept arguments that erasing timestamps are inevitable just because
* Many derivation use `fetchurl` and do not erase timestamps (so switching `fetchurl`<->`fetchgit` changes this behavior)
* The whole logic around `$SOURCE_DATE_EPOCH` (which is set to the timestamp of the newest source file) relies on the fact that the timestamps of source files are not erased.
