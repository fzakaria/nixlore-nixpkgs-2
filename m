From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove stdenv where not needed
Date: Tue, 26 Jan 2021 15:17:33 +0000
Message-ID: <110687.c767612887@nixpkgs.nixlore.dev>
In-Reply-To: <110687@nixpkgs.nixlore.dev>
References: <110687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110687#issuecomment-767612887
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I appreciate the effort but I am affraid that we break plugins again
> 
> It seems unlikely to break plugins this time because the change is being performed on files with only one occurrence of `stdenv` (which cannot be a free variable). For breakage to happen like it did in `stdenv.lib` -> `lib` we need to have at least 2 occurrences, one in the input params and the rest in the body.

This is incorrect. If you have something like

```nix
{ foo, bar, baz, stdenv, ...}@args:

import ./quux.nix args {
  # stdenv is not used
}
```

and `quux.nix` requires the `stdenv` attr, then evaluation will fail when you remove `stdenv` argument attrs.

This PR broke `emacs.pkgs.trivialBuild` (see #110861) as a result. It's probably an edge case, but there may be other instances.
