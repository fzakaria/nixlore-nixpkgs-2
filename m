From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] prefetch-yarn-deps, fetchYarnDeps: init
Date: Sun, 17 Oct 2021 12:58:34 +0000
Message-ID: <140701.r781442216@nixpkgs.nixlore.dev>
In-Reply-To: <140701@nixpkgs.nixlore.dev>
References: <140701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140701#pullrequestreview-781442216
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Without a preexisting FOD output, the error will not be informative. I hope we are correct to assume that it's unlikely to happen in practice

Isn't that a common issue with FODs?

While I'd personally prefer to generate fixed-output drvs while reading a lock-file at eval time (despite increased eval-times, see e.g. https://github.com/edolstra/import-cargo), I acknowledge that this is pretty complex for Yarn's lockfiles.

Since this also avoids relying on tools such as Yarn that bring in potential impurities or imply a risk of hard upgradability in case something changes internally (e.g. the issues we have with Go 1.17), I think that this is a good solution for us, hence :+1:
