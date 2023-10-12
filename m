From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkDerivation, bintools-wrapper: move `defaultHardeningFlags` determination to `bintools-wrapper`
Date: Thu, 12 Oct 2023 22:17:28 +0000
Message-ID: <259070.c1760448723@nixpkgs.nixlore.dev>
In-Reply-To: <259070@nixpkgs.nixlore.dev>
References: <259070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259070#issuecomment-1760448723
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any advantage to keeping defaults that get used in the build-support scripts when NIX_HARDENING_ENABLE is unset rather than unconditionally setting it? Seems more complicated substituting it into them like this.

:thinking: Defaults need to exist at _some_ level (even if those defaults are "empty").

And remember, the cc & bintools wrappers don't _just_ get used via `mkDerivation` - they are also used whenever a user uses a nix-supplied compiler. Deciding that in a vanilla shell environment, a nix-supplied compiler won't add any extra hardening flags would be a significant behaviour change. And significant behaviour changes are something I'm trying to avoid.

> Looks like mismatched defaults are still sneaking through in `pkgs/build-support/cc-wrapper/fortran-hook.sh`

Damn that complicates things.
