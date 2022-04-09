From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sip: ./fix-manylinux-version.patch powerpc64le->ppc64le
Date: Sat, 09 Apr 2022 23:01:11 +0000
Message-ID: <168053.c1094138158@nixpkgs.nixlore.dev>
In-Reply-To: <168053@nixpkgs.nixlore.dev>
References: <168053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168053#issuecomment-1094138158
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the record, I grabbed the list of tags and supported versions from [PEP 600](https://peps.python.org/pep-0600/), which does not mention powerpc64le at all.

Yes, I believe that was the correct thing to do.

> I found [an issue](https://github.com/pypa/manylinux/issues/687) which suggests that ppc64le vs. powerpc64le depends on what the distro decides.

My reading is that the [PEP600 standard adopted the architecture names that Fedora was using in 2014](https://github.com/pypa/manylinux/issues/687#issuecomment-666362947).

Since 2014, Fedora may or may not have switched to the binutils/gcc/autoconf name `powerpc64el` (which is stable and does not change over time).   I don't think this is relevant unless PEP600 is updated or superseded. The fact that PEP600 copied Fedora at the time it was written shouldn't imply that whenever Fedora changes their policy it retroactively changes the PEP600 standard, should it?
