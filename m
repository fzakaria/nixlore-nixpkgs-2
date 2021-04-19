From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_Add_a_warning_comment_on_commits_that_violate_h?= =?utf-8?q?ttps://github.com/NixO=E2=80=A6?=
Date: Mon, 19 Apr 2021 11:45:18 +0000
Message-ID: <119859.rc615775568@nixpkgs.nixlore.dev>
In-Reply-To: <119859.patch.436161a2b83c@nixpkgs.nixlore.dev>
References: <119859@nixpkgs.nixlore.dev> <119859.patch.436161a2b83c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119859#discussion_r615775568
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/direct-push.yml b/.github/workflows/direct-push.yml
> @@ -0,0 +1,28 @@
> [...]
> +      GITHUB_REPOSITORY: ${{ github.repository }}
> +    steps:
> +    - name: Check if commit is a merge commit
> +      id: ismerge
> +      run: |
> +        ISMERGE=$(curl -H 'Accept: application/vnd.github.groot-preview+json' -H "authorization: Bearer ${{ secrets.GITHUB_TOKEN }}" https://api.github.com/repos/${{ env.GITHUB_REPOSITORY }}/commits/${{ env.GITHUB_SHA }}/pulls | jq -r '.[] | select(.merge_commit_sha == "${{ env.GITHUB_SHA }}") | any')
> +        echo "::set-output name=ismerge::$ISMERGE"
> +    - name: Warn is it was a direct push

Possibly a typo here? Should this say "Warn that it was a direct push"?
