From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maintainer team wanted for looking after pkgsStatic
Date: Tue, 10 Nov 2020 19:45:22 +0000
Message-ID: <103290.c724925916@nixpkgs.nixlore.dev>
In-Reply-To: <103290@nixpkgs.nixlore.dev>
References: <103290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103290#issuecomment-724925916
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Aside from a team it is important to decide what packages are considered blocking and should be built by Hydra.

It's not really aside from a team. Anything above Tier-4 assumes ability to reasonably quickly find people who can investigate breakages…

>`pkgsStatic` is listed in the [RFC](https://github.com/NixOS/rfcs/blob/master/rfcs/0046-platform-support-tiers.md#appendix-a-non-normative-description-of-platforms-in-november-2019) as Tier 4 (x86_64-linux, gcc+musl — static). To upgrade to Tier 3 we could make the `stdenv` blocking. To go to Tier 2, we need to start building a lot more on Hydra, at which point we need to consider resources.

If I am cc-ed as RFC-0046 specialist, I would like to remind that Tier-3 does not assume any channel blockers. Also, to claim full Tier-3 we need a team if only to understand what works and what doesn't. libX11 missing symbols needed by rev-deps doesn't sound compatible with «popular packages mostly work» to me, to be honest.

I think right now the static builds are actually close to Tier 3 both in Hydra support and impact tolerance, even if the platform seems to be in a shape closer to Tier-4 package-wise. I find it perfectly fine as long as nobody is specifically annoyed by the static-build-related changes. And of course there are some general benefits of having at least something static work.
