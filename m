From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: fix backward multiple outputs conditional
Date: Wed, 24 Jun 2020 22:12:59 +0000
Message-ID: <91277.c649100823@nixpkgs.nixlore.dev>
In-Reply-To: <91277@nixpkgs.nixlore.dev>
References: <91277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91277#issuecomment-649100823
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’ve done some additional work now to also fix this for CMake, which implemented its own version of this. One thing I’d like to understand before this is merged is the purpose of [a714284](https://github.com/NixOS/nixpkgs/commit/a714284d8b7d2dac3ed2c76670f290fe332da00c), which I’ve essentially reverted here to allow the CMake setup hook to use the same variable as stdenv to disable the output options. Perhaps @ttuegel or @vcunat can shed some light on that?

Yeah, I do not understand that either. The `setOutputFlags` only disables setting `configureFlags` and `installFlags` (even [then](https://github.com/NixOS/nixpkgs/blob/a714284d8b7d2dac3ed2c76670f290fe332da00c/pkgs/build-support/setup-hooks/multiple-outputs.sh#L47-L63)). CMake does not use `configureFlags` so the only reason they could be disabling it is to avoid setting `installFlags`. But CMake generates regular `Makefile`s and `make` should not give a darn if `pkgconfigdir`, `m4datadir` or `aclocaldir` is set.

> I’m also a bit unsure whether my choice not to set the CMake options for single-output derivations is the right one. This does match what we’ve always done in stdenv, but CMake has set them unconditionally for a long time. So feedback on that would be appreciated.

I do not see why that would be a problem other than masking broken packages that expect the paths are relative. But some people might consider it a benefit: https://github.com/NixOS/nixpkgs/pull/52859#issuecomment-450256748

> Finally, I did a search through the codebase for packages that manually did something to share/doc, and fixed any packages I found that looked like they would be affected by this change, hence the last three commits.

:+1:
