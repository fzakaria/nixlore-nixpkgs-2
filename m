From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] python310Packages.nbconvert: use mistune 2.x
Date: Sat, 20 Aug 2022 08:04:14 +0000
Message-ID: <187550.c1221254569@nixpkgs.nixlore.dev>
In-Reply-To: <187550@nixpkgs.nixlore.dev>
References: <187550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187550#issuecomment-1221254569
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This requires `mistune_2_0` to become the package set default. In principle we don't do such upgrades.

To clarify. The package is publicly available in the package set. Changing major version *likely* changes the API causing breakage for not only our packages that depend on it (which could be fixable) but also for third-party users that use the package directly. That is, they have to deal with an unexpected change in behavior.

This package probably should have been upgraded before the 22.05 release, judging from the history of releases of of the package.

Now, if we deem the CVE to be so important and it has a massive impact on the package set and it is considered unlikely and acceptable that direct users of mistune 0.8.4 have their packages break because they're relying on this old version, we could do the upgrade.
