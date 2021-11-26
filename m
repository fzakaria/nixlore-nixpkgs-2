From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pandas: remove optional dependencies
Date: Fri, 26 Nov 2021 11:53:11 +0000
Message-ID: <147187.c979922849@nixpkgs.nixlore.dev>
In-Reply-To: <147187@nixpkgs.nixlore.dev>
References: <147187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147187#issuecomment-979922849
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why did you self merge a mass rebuild with potential breaking changes without any other review to master? That would have been a perfect candidate for staging to find potential regressions.

> Might break some reverse dependencies if they did not specify their dependencies correctly.

Packages that are drawn in through some dependency already could be omitted because while you create the package you wouldn't receive any error if they are missing. I don't think it is safe to assume here that everything will just work.

> Bit more rebuilds but it is Python

Please keep in mind that python is used in several build systems and this rebuilds things like noto-fonts-emoji and twitter-color-emoji which IIRC compresses the emojis which takes a good while to build.
