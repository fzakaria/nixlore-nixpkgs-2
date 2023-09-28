From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/check-by-name: Better error when base branch also fails
Date: Thu, 28 Sep 2023 07:15:55 +0000
Message-ID: <257735.rc1339643099@nixpkgs.nixlore.dev>
In-Reply-To: <257735.rc1339471205@nixpkgs.nixlore.dev>
References: <257735@nixpkgs.nixlore.dev> <257735.rc1339471205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257735#discussion_r1339643099
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-by-name.yml b/.github/workflows/check-by-name.yml
> @@ -51,4 +61,22 @@ jobs:
> [...]
> +            echo "The check fails on the base branch $GITHUB_BASE_REF, now checking the PR"
> +            if check "$merged_sha"; then
> +              echo "The check succeeds on the PR, so this fixes the base branch $GITHUB_BASE_REF, nicely done!"
> +            else
> +              echo "The check also fails on the PR, unknown if only this PRs changes would satisfy the check, the base branch $GITHUB_BASE_REF needs to be fixed"
> +              false
> +            fi
> +          fi

what about adding a nice job summary https://github.blog/2022-05-09-supercharging-github-actions-with-job-summaries/
