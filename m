From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add SerenityOS as target
Date: Wed, 28 Jun 2023 11:41:48 +0000
Message-ID: <186484.c1611249546@nixpkgs.nixlore.dev>
In-Reply-To: <186484@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484#issuecomment-1611249546
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we please have an example where we've been burned in the past by this?

Example one: I maintain QEMU.  For a long time updating QEMU was a total nightmare, because of Darwin patches that were applied in Nixpkgs, and those were just the bare minimum to deal with QEMU depending on a newer SDK than we are able to provide.  Updates would be delayed weeks because of the need to update patches, and because they were for Darwin, I couldn't even test them.  Later there was a proposal to add **eleven** more patches to implement 9p support on Darwin.  I put my foot down, because at that point there's no way I'd be able to handle updates without them getting blocked on Darwin.  As a result, the patches were submitted and accepted upstream, and now every QEMU user on Darwin, not just Nixpkgs users, benefits from that support, and I don't have to try to rebase a dozen patches for a platform I don't use every time I update QEMU.

Example two: we patch systemd to work on musl, because upstream is hostlie to musl.  As a result of a compromise with the systemd maintainers, these patches are only applied during musl builds, so they don't have to wait for updated musl patches to update systemd.  (This is the same setup originally proposed for the Serenity toolchain.)  This _works_, but it means that as musl enthusiasts, we have to be very on the ball so that new systemd releases don't completely break the ability to run NixOS on musl.  (Basically, the patches have to be updated before systemd gets out of staging.)  A lot of work would have been saved if upstream had been willing to accept those patches once, so they didn't have to be redone every time.  Sadly, in this case that didn't happen, so we're stuck with extra boring, repetitive work forever keeping those patches up to date.  It was absolutely worth the attempt to upstream the patches to try to save all that future work, especially because, if upstream is entirely unwilling to support a platform, it's probably not going to take very long to find that out.
