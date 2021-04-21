From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] [20.09] perlPackages.Mojolicious: 8.58 -> 9.17
Date: Wed, 21 Apr 2021 12:43:28 +0000
Message-ID: <119417.c824030026@nixpkgs.nixlore.dev>
In-Reply-To: <119417@nixpkgs.nixlore.dev>
References: <119417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119417#issuecomment-824030026
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like a low severity context dependent DoS vulnerability, so don't think we need to backport a fix.

Asked on #mojo @ Freenode, got some clarification:
```
14:09 <stigo> hi there! trying to figure out the impact of the vulnerability patched in mojolicious 9.11 (in commit a0c4576), in particular if it is severe enough to patch into 8.x for nixos. the closest I found was a comment on ticket 1736 saying "... has the potential to be exploited for a DoS attack. So we will consider this a security issue, but a fairly harmless." (cc: zakame)
14:10 <stigo> any more info on it?
14:29 <mishanti1> stigo: It is critical for those users who cannot with sufficient speed process logs generated. So eg. for us it is a total non-issue, but for others it might be a serious liability.
14:30 <mishanti1> If you logging infrastructure would be brought to its knees under load over a certain amount then it is definitly something worth looking to.
14:30 <mishanti1> But only you can answer the question if it is serious _for you_ or not.
14:35 <kraih> for most it won't be particularly severe
```
