From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbench: supply stdenv.glibc.static since Makefile uses -static
Date: Wed, 11 May 2022 03:12:52 +0000
Message-ID: <172173.c1123133954@nixpkgs.nixlore.dev>
In-Reply-To: <172173@nixpkgs.nixlore.dev>
References: <172173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172173#issuecomment-1123133954
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We usually create merge commits which are missing with this, that's why i haven't used it.

I massively prefer squashing, it keeps the history readable and cherry-pickable (you can't `git cherry-pick` a merge commit).

Git merges were never meant to be used the way the github web UI uses them -- for applying patchsets.  Git merges were always meant for long-lived branches that get merged more than once, like our `staging` and `staging-next`.

Github pushes excessive use of merge commits because they don't like the fact that rebasing/cherrypicking a commit changes its hash.  This costs them more storage (less deduplication), but the real problem is that it breaks all their big data analytics.
