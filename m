From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "wireguard-tools: allow system resolvconf implementation if available"
Date: Tue, 23 Nov 2021 00:43:23 +0000
Message-ID: <147062.c976045461@nixpkgs.nixlore.dev>
In-Reply-To: <147062@nixpkgs.nixlore.dev>
References: <147062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147062#issuecomment-976045461
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh well... That didn't go to plan. Sorry. 😅 

The root cause of the issue is that systemd also has a resolvconf program which is a symlink to resolvectl which obviously will not work. I assumed changing the PATH order wouldn't break anything and only improve the situation for some people to make wireguard work for them. Since @Mic92 is a maintainer of this package and in addition to that a well known and trusted community member and also @Artturin said this should improve the current situation I thought I could safely count on there knowledge about nix but mistakes happen.

PS: I wouldn't mind if you could be a bit more chilled about this. Mistakes happen and the discussion in the other PR evolved around what is the perfect solution which this never claimed to be and how nix should decide on which resolvctl to use which would also require a bigger refactor and would be totally out of scope of the PR. It was supposed to be a stop gap one off hack solution to make the situation a little bit better not a perfect solution.

> resume discussion on the original PR

This discussion would be better held in an issue which is not closed since GitHub does not allow re-opening merged PRs and notifications for such are easily discarded if you have multiple thousands.
