From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: Allow user to override -target for clang
Date: Wed, 15 Jun 2022 15:31:29 +0000
Message-ID: <176152.c1156621718@nixpkgs.nixlore.dev>
In-Reply-To: <176152@nixpkgs.nixlore.dev>
References: <176152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176152#issuecomment-1156621718
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this file already exist or is it missing: add-local-cflags-before.sh?

Does not exist. default.nix will create it for clang, if gcc ever needs a gcc only flag at runtime we could have a `add-gcc-local-cflags-before.sh`.

> > @mmlb I don't know why bintools wrapper uses two different names either. Do you, @thefloweringash?
> 
> Are we looking at extra "ld" in "add-local-**ld**flags-before.sh" that's not in "add-flags.sh"? If I was the one that introduced those (and history seems to indicate it was), then it was just an oversight.

Are we talking about the reason for `add-local-cflags-before.sh` vs `cc-cflags-before` (and the equivalent `ld` in bintools)? If so I think it makes sense to have the `local` in there. `add-flags` doesn't source the `add-cflag.sh` it reads it in directly to the variable being assigned. Both uses of `local` need to be run so that it can interpret the `${params[@]}` array.
