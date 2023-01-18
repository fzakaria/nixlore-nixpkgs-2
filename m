From: "andrewhamon" <andrewhamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update watchman (and create all the packages it now depends on)
Date: Wed, 18 Jan 2023 07:22:22 +0000
Message-ID: <181787.c1386599202@nixpkgs.nixlore.dev>
In-Reply-To: <181787@nixpkgs.nixlore.dev>
References: <181787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181787#issuecomment-1386599202
X-GitHub-Login: andrewhamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, merged master, as expected builds were broken. I'm upgrading everything to latest.

- `rsocket-cpp` was broken, but I don't think its a dependency in newer versions of these packages. The repo seems very unmaintained. Solution: delete this dep.
- new versions of these packages (i.e. from yesterday) were broken when building against `folly` (last upgraded a few months ago). To fix, I upgraded `folly` to latest as well - if this ends up breaking downstream packages I might try going the other direction and pinning everything in this PR to versions contemporary with the current version of `folly` in nixpkgs.

At this point, I have everything building _except_ watchman itself, which feels like decent progress.
