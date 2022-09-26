From: "CrystalGamma" <CrystalGamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] powerpc64*: use --with-long-double-format=ieee
Date: Mon, 26 Sep 2022 21:54:23 +0000
Message-ID: <170215.c1258678672@nixpkgs.nixlore.dev>
In-Reply-To: <170215@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215#issuecomment-1258678672
X-GitHub-Login: CrystalGamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I ran into trouble with that in #192670 without this PR. Let me know if you have any clues on how to deal with that, or if you've ever seen it come up before.

i don't remember having issues with that before. It's strange that no other package seems to be affected by this, you'd think that `signal.h` would be included all over the place. Yet the command line for that compile job doesn't look particularly suspicious either.

> > I didn't investigate further, preferring to start a build based on the newly-pushed commits, I'll let you know how it turns out.
> 
> Please do let me know if there are any failures, and which packages they occur in, and I'll look at them.

I have the bpftools build failure you mentioned, and then I have a test suite failure on 2 derivations building boehm-gc (not sure why there are 2 of them, they are the same version). The Nix package seems to be cursed. Before the rebase one of the build failures was the AWS client thing (which is a dep of nix, like boehm-gc) failing on a `-Werror=deprecated-declarations` or something.

> Also, we have a NixOS installer now: #192672

That's about an installer *image*? I was confused for a bit because I was pretty sure nixos-install had always worked.

I'm surprised the bootloader config works … I remember having to patch the generic-extlinux-compatible config generator to use absolute paths based on the /boot FS root because petitboot didn't deal with relative paths correctly (or does sdImage generate its own bootloader config?) …
