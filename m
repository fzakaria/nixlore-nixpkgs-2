From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.zc_buildout: 2.13.4 -> 3.0.0b2
Date: Fri, 03 Sep 2021 11:57:29 +0000
Message-ID: <136491.c912482198@nixpkgs.nixlore.dev>
In-Reply-To: <136491@nixpkgs.nixlore.dev>
References: <136491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136491#issuecomment-912482198
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that setuptools dropped a feature buildout requires so there are two options:
- Use an older version of setuptools, before they dropped easy_install support, which seems to be 52 [1]
- Merge this PR bumping buildout to 3.x, but the problem is that this version is a prerelease and the concern is how much different would be this prerelease to the final release

I vote for the second option, setuptools has a massively wider usage, buildout is just used in a few packages [2] so if something breaks it should be trivial to fix.

Diff-wise LGTM

[1] https://github.com/buildout/buildout/pull/549
[2] https://github.com/NixOS/nixpkgs/search?q=buildout
