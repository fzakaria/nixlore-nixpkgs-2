From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING: rebase master to staging without pinging people
Date: Wed, 30 Mar 2022 22:50:59 +0000
Message-ID: <166472.rc839027818@nixpkgs.nixlore.dev>
In-Reply-To: <166472.rc839007340@nixpkgs.nixlore.dev>
References: <166472@nixpkgs.nixlore.dev> <166472.rc839007340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166472#discussion_r839027818
X-GitHub-Login: mweinelt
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

The merge base between master and staging is usually older than staging itself, and in between that diff there may be conflicting changes still.
