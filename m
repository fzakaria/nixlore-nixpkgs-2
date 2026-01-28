From: "McDutchie" <McDutchie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: Fix _CS_PATH to include default profile
Date: Wed, 28 Jan 2026 22:23:33 +0000
Message-ID: <94937.c3814239219@nixpkgs.nixlore.dev>
In-Reply-To: <94937@nixpkgs.nixlore.dev>
References: <94937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94937#issuecomment-3814239219
X-GitHub-Login: McDutchie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. I think maybe this issue/PR combo just spent so long lost in the couch cushions that this bit wasn't in focus when shelvacu   suggested re-adding `/usr/bin:/bin` to the end of `_CS_PATH`, but I think I agree with your original assessment that the profile path belongs at the end?

It would make no difference on NixOS, but on third-party systems with nixpkgs (at least those that put their standard utilities in /bin and /usr/bin) it would mean default utilities take precedence over anything installed in the profile directory. And that does make sense. I've updated the PR accordingly.
