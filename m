From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkDerivation, bintools-wrapper: move `defaultHardeningFlags` determination to `bintools-wrapper`
Date: Thu, 12 Oct 2023 22:28:52 +0000
Message-ID: <259070.c1760457895@nixpkgs.nixlore.dev>
In-Reply-To: <259070@nixpkgs.nixlore.dev>
References: <259070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259070#issuecomment-1760457895
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like mismatched defaults are still sneaking through in `pkgs/build-support/cc-wrapper/fortran-hook.sh`

This is a problem for your PR too, because having an always-set `NIX_HARDENING_ENABLE` would make the for fortran the same as for the c compiler, which they're (apparently) deliberately not.
