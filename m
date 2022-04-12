From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/linux: add powerpc64le bootstrap-files
Date: Tue, 12 Apr 2022 20:37:53 +0000
Message-ID: <168199.c1097193996@nixpkgs.nixlore.dev>
In-Reply-To: <168199@nixpkgs.nixlore.dev>
References: <168199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168199#issuecomment-1097193996
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1
> 
> I wonder what causes the eval failure without this? Extending the package-in-question's `meta.platforms` would probably be prudent.

Apparently setting this wasn't necessary.  I just tried the same command again without that environment variable and it evaluated correctly (I didn't wait for the build to finish though).

Edit: ah, I needed it for my `ghc` PR, and just got in the habit of adding it to invocations of `nix` on my powerpc64le machine.  It looks like the `ghc` package is the only one that needs it.

In general I in no particular hurry to remove the need for things like `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1`.  Getting back to our earlier discussion about the notion of "support" (and my complaint that English uses the same word for both "code that handles this case" and "the burden of helping users"), I agree that this kind of "support" should be changed with great caution and careful consideration, because removing a flag like this does advertise to users that "you should expect this to work", which can reflect badly on nixpkgs if it doesn't.

On the other hand, the kind of "support" that involves merging one-liners to add bootstrap hashes and or an extra line to a Rosetta Stone somewhere -- I think that adding that kind of "support" shouldn't be held to any higher standard than any other PR submitted to nixpkgs.
