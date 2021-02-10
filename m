From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $SOURCE_DATE_EPOCH is always 1 if `src=` points to a local directory
Date: Wed, 10 Feb 2021 21:00:22 +0000
Message-ID: <112595.c777032469@nixpkgs.nixlore.dev>
In-Reply-To: <112595@nixpkgs.nixlore.dev>
References: <112595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112595#issuecomment-777032469
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > No, why?
> > `fetchurl`'ed tarballs are unpacked on `unpackPhase`, `fetchgit`'ed are copied.
> 
> If unpack them, move them to $out then Nix will just remove timestamps again.

They moved not to `$out`, but to `$NIX_BUILD_TOP` to run `patchPhase`, `configurePhase`, etc.

Imagine the world like our, but `fetchFromGitHub` does not unpack tarballs and `fetchgit` makes tarballs after `git clone` (let keep `src=./dev/dir` case aside for a while as it might require some C++ coding).
Then all `fetch*` are consistent.
