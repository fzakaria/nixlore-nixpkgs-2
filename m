From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [WIP] SuperSlicer 2.4.58.5 and SuperSlicer 2.5.59.2
Date: Thu, 14 Sep 2023 12:29:19 +0000
Message-ID: <225817.c1719356264@nixpkgs.nixlore.dev>
In-Reply-To: <225817@nixpkgs.nixlore.dev>
References: <225817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225817#issuecomment-1719356264
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Moredread @Slabity @matejc Thanks for your patience. The PR is now ready for final review.
Help with building and testing the different version on different architectures would be greatly appreciated. Unfortunately the packages take a while to build, and I can only really test on x86_64-linux.

Regarding the CI failures:
- aarch64-linux fails occasionally due to OOM during compilation. There's nothing we can really do about that, but I'm somewhat hopeful it should work.
- Darwin builds fail because mesa is marked as broken on Darwin, and we depend on Mesa via OpenCASCADE. I think the dependency on Mesa might be newly introduced and not really necessary, but I don't really want to investigate this further since I'm not using Darwin. Unless I'm mistaken, we previously had working PrusaSlicer/SuperSlicer builds on Darwin. Anyways, this is *not* a new failure due to this PR.
