From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: add rebase-staging.yml
Date: Thu, 24 Dec 2020 15:52:54 +0000
Message-ID: <107520.rc548574568@nixpkgs.nixlore.dev>
In-Reply-To: <107520.patch.f6ff4fd3feb4@nixpkgs.nixlore.dev>
References: <107520@nixpkgs.nixlore.dev> <107520.patch.f6ff4fd3feb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107520#discussion_r548574568
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/rebase-staging.yml b/.github/workflows/rebase-staging.yml
> @@ -0,0 +1,50 @@
> [...]
> +          fi
> +          git config --global user.email "41898282+github-actions[bot]@users.noreply.github.com"
> +          git config --global user.name "github-actions[bot]"
> +          git fetch origin
> +          gh pr checkout "$PULL_REQUEST"
> +          git rebase \
> +            --onto="$(git merge-base origin/master origin/staging)" \
> +            "HEAD~$(git rev-list --count HEAD ^master)"

I think this could be extracted into a script that can be executed from the CLI
