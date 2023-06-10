From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] treewide: make many outputs that contain zip files reproducible
Date: Sat, 10 Jun 2023 16:38:45 +0000
Message-ID: <236976.r1473454013@nixpkgs.nixlore.dev>
In-Reply-To: <236976@nixpkgs.nixlore.dev>
References: <236976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236976#pullrequestreview-1473454013
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

For posterity, I derived two learnings from this PR:

1. `zip` should be followed by `strip-nondeterminism`.
2. `tar` should be passed `--sort=name` and `--mtime="@$SOURCE_DATE_EPOCH"` options.

Are there cases when this isn't needed and, if so, how could it be determined mechanistically.  Food for thought: could it be possible to wrap `zip` and `tar` in variants that do this for us atomically when invoked?

Thank you for persevering.

Reviewed-by: tjni <tjni@users.noreply.github.com>
