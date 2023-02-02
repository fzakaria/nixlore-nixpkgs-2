From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud26: init at 26.0.0beta1
Date: Thu, 02 Feb 2023 16:17:04 +0000
Message-ID: <212912.c1414003658@nixpkgs.nixlore.dev>
In-Reply-To: <212912@nixpkgs.nixlore.dev>
References: <212912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212912#issuecomment-1414003658
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> yeah, doing this via an overlay is near impossible via the `let` usage of the `generic` function. are you recommending passing the current `generic` function through some symbol like `pkgs.nextcloud.mkDerivation`?

Yes, for example.



> and my actions there reflected my own interest

For that I just use my fork. I don't think we should backport most commits I cherry-picked in my branch especially the breaking ones.

https://github.com/NixOS/nixpkgs/compare/nixos-22.11...SuperSandro2000:nixpkgs:nixos-22.11




> that said, I would ask how much we concerned with people accidentally upgrading? I get that downgrades are impossible, but that this is a problem with loads more software than nextcloud. e.g. signal. also, there are a lot of things that even jumping between stable releases can break, and as you call out it is impossible to go back. as such, my upgrade process usually involves a pile of backups, and a well laid plan; I get that everybody may not, but there is only so much we can do?

There is one easy thing we can do: not offer pre releases of softwares which are known to have such breakages and especially not backport them.

Also we avoid having a pre release on a release branch on the branch off which requires more work from the release team.



> could merge the package with a broken or unsupported platform flag? this is kind of a misuse of those flags, so maybe the right move is to advocate for the idea of a "beta/prerelease/unstable" flag in derivation metadata?

This is just extra work for us. We should rather make it possible for people to easily construct their own package and by that making it easily possible for people to test prereleases in an overay.
