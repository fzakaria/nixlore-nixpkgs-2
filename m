From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING: rebase master to staging without pinging people
Date: Wed, 30 Mar 2022 22:41:46 +0000
Message-ID: <166472.rc839023511@nixpkgs.nixlore.dev>
In-Reply-To: <166472.rc839007340@nixpkgs.nixlore.dev>
References: <166472@nixpkgs.nixlore.dev> <166472.rc839007340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166472#discussion_r839023511
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -52,6 +52,35 @@ In addition to writing properly formatted commit messages, it's important to inc
> [...]
> +```console
> +# Find the common base between two branches
> +common=$(git merge-base upstream/master upstream/staging)
> +# Find the common base between your feature branch and master
> +commits=$(git merge-base $(git branch --show-current) upstream/master)
> +# Rebase all commits onto the common base
> +git rebase --onto=$common $commits
> +# Force push your changes

Rebasing onto upstream/staging should only be done after having force-pushed *and* switched the target branch in GitHub (see https://github.com/NixOS/nixpkgs/pull/166472#discussion_r838982527). (I may be misunderstanding your suggestion though)
