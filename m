From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.05] temporal-cli: Fix Darwin builds with sandbox enabled
Date: Sun, 23 Jul 2023 23:01:26 +0000
Message-ID: <245110.r1542412994@nixpkgs.nixlore.dev>
In-Reply-To: <245110@nixpkgs.nixlore.dev>
References: <245110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245110#pullrequestreview-1542412994
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

My rationale for backporting is:

- The build is broken for Darwin users with sandbox enabled, and Hydra currently is not building due to https://github.com/NixOS/nixpkgs/issues/243087, so those users cannot obtain from nixpkgs binary cache
- There is a fix for that issue, but it is not yet merged and backporting that will have conflicts without these changes

I have verified build on this branch for x86_64-linux and x86_64-darwin (with sandbox).

But I’m also fine manually backporting https://github.com/NixOS/nixpkgs/pull/243518 once its merged.

Reviewed-by: amarshall <amarshall@users.noreply.github.com>
