From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maintainer team wanted for looking after pkgsStatic
Date: Tue, 10 Nov 2020 17:20:01 +0000
Message-ID: <103290.c724845995@nixpkgs.nixlore.dev>
In-Reply-To: <103290@nixpkgs.nixlore.dev>
References: <103290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103290#issuecomment-724845995
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aside from a team it is important to decide what packages are considered blocking and should be built by Hydra.

`pkgsStatic` is listed in the [RFC](https://github.com/NixOS/rfcs/blob/master/rfcs/0046-platform-support-tiers.md#appendix-a-non-normative-description-of-platforms-in-november-2019) as Tier 4 (x86_64-linux, gcc+musl — static). To upgrade to Tier 3 we could make the `stdenv` blocking. To go to Tier 2, we need to start building a lot more on Hydra, at which point we need to consider resources.

So, what packages to build, and what to block on?

cc @7c6f434c
