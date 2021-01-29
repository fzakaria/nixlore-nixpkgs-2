From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/rebase.yml: rebase for multiple branches
Date: Fri, 29 Jan 2021 09:25:13 +0000
Message-ID: <110843.rc566685784@nixpkgs.nixlore.dev>
In-Reply-To: <110843.patch.c97982263ba9@nixpkgs.nixlore.dev>
References: <110843@nixpkgs.nixlore.dev> <110843.patch.c97982263ba9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110843#discussion_r566685784
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/rebase-staging.yml b/.github/workflows/rebase-staging.yml
> @@ -3,13 +3,13 @@ on:
> [...]
> +# This action allows people with write access to the repo to rebase a PRs base branch
> +# by commenting `/rebase ${branch}` on the PR while avoiding CODEOWNER notifications.
>  
>  jobs:
>    rebase:
>      runs-on: ubuntu-latest
> -    if: github.repository_owner == 'NixOS' && github.event.issue.pull_request != '' && contains(github.event.comment.body, '/rebase-staging')
> +    if: github.repository_owner == 'NixOS' && github.event.issue.pull_request != '' && contains(github.event.comment.body, '/rebase')

Should be even backwards compatible.
