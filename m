From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn2nix: extend NixOS/nix#5128 workaround to 2.4+
Date: Tue, 10 May 2022 20:04:17 +0000
Message-ID: <171379.c1122809723@nixpkgs.nixlore.dev>
In-Reply-To: <171379@nixpkgs.nixlore.dev>
References: <171379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171379#issuecomment-1122809723
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was considering doing something like this, wasn't sure whether performance would be a problem.

I think the condition should be `isGitRev(branch)` though (~`rev` is always a revision~ never mind). And drop the `branch === rev` check or make it `rev.startsWith(branch)` (`branch` could be a short commit hash resolved to a long `rev`).

Actually if we go with `rev.startsWith(branch)` I guess we don't need the `isGitRev` check anymore?
