From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] powerpc64*: use --with-long-double-format=ieee
Date: Tue, 02 Aug 2022 21:50:19 +0000
Message-ID: <170215.c1203248274@nixpkgs.nixlore.dev>
In-Reply-To: <170215@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215#issuecomment-1203248274
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for testing/noticing this!

> I think if we want to enable this, could it be a configurable option?

I like that idea, I'm just not sure how to expose it.

> Or is it too complicated due to the conditional patching of downstream packages?

No, it's very simple actuallly:

* In the long term, to disable IEEE long double, you simply remove [this line](https://github.com/NixOS/nixpkgs/pull/170215/files#diff-b68e2d45af17d99accb2e77b98888be4c98b9586a03556cc8db4ca6bf6674d9dR18).
  * You might need to change `ieee` to `ibm` someday if `gcc` change their defaults.

* In the short term you also need to revert [this commit](672da43a71ebde87135646a39cd0dc11fdd7ad15), but it will be reverted in nixpkgs after the bootstrap-files are rebuilt.

Do you have any ideas on how to expose the configurable option?

I feel uneasy about inventing our own `gnu-config` string for this configuration, since autoconf/gcc/glibc have steadfastly refused to make the long-double implementation visible there.  I'm also not so sure about adding a new entry to `examples.nix` with the same `gnu-config` string but somehow special and different from `examples.powernv` and `examples.ppc64`.  The `examples.nix` file isn't really supposed to be an "official list"; it's just supposed to be a convenience so people don't need to write parentheses and `"`-marks on the command line when they reference `pkgsCross`.

I believe the intent is that it should be safe to assume that by extracting `platform.config` and re-parsing it into a new `platform` object, no information is lost except for the three fields found in `lib/systems/platforms.nix`: compiler invocation flags (`platform.gcc` and `platform.rustc`) and kernel configuration parameters (`platform.linux-kernel`).
