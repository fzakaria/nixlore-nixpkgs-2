From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/rebase.yml: rebase for multiple branches
Date: Fri, 29 Jan 2021 16:26:41 +0000
Message-ID: <110843.rc566940118@nixpkgs.nixlore.dev>
In-Reply-To: <110843.patch.c97982263ba9@nixpkgs.nixlore.dev>
References: <110843@nixpkgs.nixlore.dev> <110843.patch.c97982263ba9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110843#discussion_r566940118
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/rebase-staging.yml b/.github/workflows/rebase-staging.yml
> @@ -21,40 +21,103 @@ jobs:
> [...]
> +      - name: setup
> +        run: |
> +          curl "https://api.github.com/repos/${{ github.repository }}/pulls/${{ github.event.issue.number }}" 2>/dev/null >pr.json
> +          cat <<EOF >>"$GITHUB_ENV"
> +          COMMITS=$(jq -r '.commits' pr.json)
> +          CURRENT_BASE=$(jq -r '.base.ref' pr.json)
> +          PR_BRANCH=$(jq -r '.head.ref' pr.json)
> +          COMMENT_BRANCH=$(echo ${{ github.event.comment.body }} | grep '/rebase' | awk '{print $2}')

This looks a bit fragile. Maybe only accept lines beginning with `/rebase`?

```suggestion
          COMMENT_BRANCH=$(echo ${{ github.event.comment.body }} | grep -E '^/rebase' | awk '{print $2}')
```
