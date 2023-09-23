From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update request: matrix-synapse 1.92.3 (security)
Date: Sat, 23 Sep 2023 10:15:27 +0000
Message-ID: <256862.c1732274222@nixpkgs.nixlore.dev>
In-Reply-To: <256862@nixpkgs.nixlore.dev>
References: <256862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256862#issuecomment-1732274222
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This only updates the version constraint in pyproject.toml / poetry[1]. We however use `pillow` provided by our python package-set. In other words, the changes in 1.92.3 are not relevant for us which is why I didn't do the upgrade (and I guess the same applies to the other maintainers).

In fact we aren't even impacted by pillow 10.0.0 being vulnerable because we use the distribution's libwebp rather than the one bundled with pillow: https://github.com/NixOS/nixpkgs/pull/255858#issuecomment-1728439470

Closing since I don't think there's anything actionable (or even security-relevant) here. (On a personal note I think that this is primarily an example of why it's good to not use vendored dependencies)

[1] https://github.com/matrix-org/synapse/compare/v1.92.2...v1.92.3
