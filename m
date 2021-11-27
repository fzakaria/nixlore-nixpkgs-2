From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/editorconfig.yml: Don't use GitHub API for PR diff.
Date: Sat, 27 Nov 2021 22:11:32 +0000
Message-ID: <147625.rc757818718@nixpkgs.nixlore.dev>
In-Reply-To: <147625.patch.a6e493123cdb@nixpkgs.nixlore.dev>
References: <147625@nixpkgs.nixlore.dev> <147625.patch.a6e493123cdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147625#discussion_r757818718
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/editorconfig.yml b/.github/workflows/editorconfig.yml
> @@ -39,6 +41,7 @@ jobs:
>      - name: Checking EditorConfig
>        if: env.PR_DIFF
>        run: |
> +        git checkout refs/remotes/pull/${{ github.event.pull_request.number }}/merge

Please move the git checkout to a separate step so that the error is clear.

https://user-images.githubusercontent.com/59103226/143722046-9a55bbc2-3f0c-42a3-bcd1-d9b0e7ec8141.png
