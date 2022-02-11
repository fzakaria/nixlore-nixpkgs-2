From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.matrix-nio: bump cachetools requirement
Date: Fri, 11 Feb 2022 20:54:02 +0000
Message-ID: <159123.c1036614009@nixpkgs.nixlore.dev>
In-Reply-To: <159123@nixpkgs.nixlore.dev>
References: <159123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159123#issuecomment-1036614009
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If some problem arises, maybe we also can remove cachetools as the dependency is optional?

Well it's optional because it's only used for e2e, which in practice means that removing it would break a lot of users that use that feature. I'm not sure how nixpkgs deals with enabling optional features in python though - for example I assume weechat-matrix uses this e2e feature even if it's not explicitly enabled in the derivation (thus it currently builds without error because this version check never triggers, but it presumably does still rely on it for e2e to work?).

I ran into this because I have a derivation that does activate the e2e feature, thus [all these normally-optional deps](https://github.com/poljar/matrix-nio/blob/master/pyproject.toml#L37) are explicitly checked against the required versions, resulting in the build failure that this PR fixes.
