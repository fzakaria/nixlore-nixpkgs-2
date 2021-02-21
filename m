From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git error when running nix-prefetch-git on some repositories
Date: Sun, 21 Feb 2021 17:12:57 +0000
Message-ID: <113926.c782890932@nixpkgs.nixlore.dev>
In-Reply-To: <113926@nixpkgs.nixlore.dev>
References: <113926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113926#issuecomment-782890932
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also run into this problem with one of my NUR packages. This may fail on some git servers that don't have 
`uploadpack.allowReachableSha1InWant` enabled, so it should fallback to a normal clone.

I've been using this patch that also performs a shallow clone: https://github.com/MetaDark/nixpkgs/commit/ec5940e4149bc30c12520abb40571673b3e7286a. The only issue I've noticed is that `git branch -a --contains` & `git tag --contains` can be pretty slow on large repos.
