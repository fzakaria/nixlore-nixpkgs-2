From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Minimal: disable optimizations
Date: Sat, 06 Jun 2020 05:53:30 +0000
Message-ID: <89489.c639989362@nixpkgs.nixlore.dev>
In-Reply-To: <89489@nixpkgs.nixlore.dev>
References: <89489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89489#issuecomment-639989362
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar Yes, they can be added back. I needed a way to get staging building again asap, and as I wrote
> I fail to see how this can still be an issue.

it turned out to be two issues at the same time (solution 913bee36eda54e1edceccdef0cb6b161ba85269e) and ofborg giving the same error while that was not possible (https://github.com/NixOS/nixpkgs/pull/89489#discussion_r435713996) . So, reverting this can be undone as long as `fetchurl` is used.

@gnprice actually the PR was fine, the issue was that I merged it after I made Python 3.8 the default interpreter, and did not let ofborg check it again.
