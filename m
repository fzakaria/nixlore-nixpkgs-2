From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wled: 0.4.4 -> 0.5.0
Date: Sun, 13 Jun 2021 18:41:55 +0000
Message-ID: <126319.r682435668@nixpkgs.nixlore.dev>
In-Reply-To: <126319@nixpkgs.nixlore.dev>
References: <126319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126319#pullrequestreview-682435668
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Marking as changes requested until above issues get resolved.

However, I would like to note that selectively choosing who can consume FOSS is very anti-FOSS. I (and assume most people) respect the view of a maintainer not wanting to support scenarios that he/she/they did not intend the software to be used (e.g. home-assistant's native installation methods).

I don't think anyone will object to you having an issue-template on your repo's which clearly states that you do not, and will not support issues outside of home-assistant's intended installation.

But what (nixpkgs) people are objecting, is that this package along with `ambee`, have been made a [core dependency](https://github.com/home-assistant/core/blob/123e8f01a19ec075b597f1052245a24c89388bf6/requirements_all.txt#L256) in [home-assistant](https://github.com/home-assistant/core/blob/123e8f01a19ec075b597f1052245a24c89388bf6/requirements_all.txt#L2364). So it's no longer an option for us to keep home-assistant up-to-date without shipping and updating your packages along with it. One option would be to drop your packages from home-assistant being part of core, and we will no longer need to achieve feature parity with home-assistant by including your packages.

If you would like for us to consume your pypi releases, then please ship tests in your sdist. The only reason why we are targeting your github is that your sdist's don't contain tests. And since nixpkgs breaks most (or all) assumptions in the name of reproducibility, we really need tests to validate that all assumptions are present during use of a package.
