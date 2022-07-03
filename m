From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit ignore deepClone and does a shallow clone anyway
Date: Sun, 03 Jul 2022 21:15:57 +0000
Message-ID: <179788.c1173173224@nixpkgs.nixlore.dev>
In-Reply-To: <179788@nixpkgs.nixlore.dev>
References: <179788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179788#issuecomment-1173173224
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My real-world scenario is for a short-lived, local only derivation where the broken aspect (non-determinism) of `deepClone` are ok.

My issue is that the doc say:
> If `deepClone` is set to true, the entire repository is cloned as opposing to just creating a shallow clone. 

but my reproducer shows that this is not the case: `--deepClone` produce a shallow clone. This should either be fixed, or `--deepClone` be removed entirely if we don't want to support it. I don't really care either way, I can use 21.05 for the non (completely) broken `deepClone` support, and, anyway, my use-case is mostly for some convenience during testing a "merge multiple repos" script, but nothing I can't live without.
