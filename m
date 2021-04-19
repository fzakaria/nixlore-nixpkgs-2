From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_Add_a_warning_comment_on_commits_that_violate_h?= =?utf-8?q?ttps://github.com/NixO=E2=80=A6?=
Date: Mon, 19 Apr 2021 12:01:47 +0000
Message-ID: <119859.rc615786225@nixpkgs.nixlore.dev>
In-Reply-To: <119859.patch.436161a2b83c@nixpkgs.nixlore.dev>
References: <119859@nixpkgs.nixlore.dev> <119859.patch.436161a2b83c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119859#discussion_r615786225
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/direct-push.yml b/.github/workflows/direct-push.yml
> @@ -0,0 +1,28 @@
> [...]
> +        ISMERGE=$(curl -H 'Accept: application/vnd.github.groot-preview+json' -H "authorization: Bearer ${{ secrets.GITHUB_TOKEN }}" https://api.github.com/repos/${{ env.GITHUB_REPOSITORY }}/commits/${{ env.GITHUB_SHA }}/pulls | jq -r '.[] | select(.merge_commit_sha == "${{ env.GITHUB_SHA }}") | any')
> +        echo "::set-output name=ismerge::$ISMERGE"
> +    - name: Warn if the commit was a direct push
> +      if: steps.ismerge.outputs.ismerge != 'true'
> +      uses: peter-evans/commit-comment@v1
> +      with:
> +        body: |
> +          @${{ github.actor }} pushed a commit directly to master/release branch

```suggestion
          @${{ github.actor }}, you pushed a commit directly to master/release branch
```

Otherwise I think it sounds a little passive aggressive.
