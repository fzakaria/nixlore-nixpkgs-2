From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {caddy2,h2o}: use hash of path as ETag in Nix store (take 2)
Date: Fri, 31 Mar 2023 22:18:43 +0000
Message-ID: <222354.c1492672995@nixpkgs.nixlore.dev>
In-Reply-To: <222354@nixpkgs.nixlore.dev>
References: <222354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222354#issuecomment-1492672995
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’m not sure if it was better to rebase the commits from the existing PR, or to merge master in the PR branch. I did the latter, but I can rebase instead if that’s a better process.

It is always better to rebase, actually you never want to merge master into a PR because it makes resolving merge conflicts and further rebases sometimes almost impossible

> use hash of path as ETag in Nix store

This is not fully reliable. A store entry should be reproducible but it is not 100% guaranteed especially with experimental impure derivations. This would work for ca derivations.
