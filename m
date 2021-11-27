From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/editorconfig.yml: Don't use GitHub API for PR diff.
Date: Sat, 27 Nov 2021 23:02:04 +0000
Message-ID: <147625.rc757819941@nixpkgs.nixlore.dev>
In-Reply-To: <147625.rc757818718@nixpkgs.nixlore.dev>
References: <147625@nixpkgs.nixlore.dev> <147625.rc757818718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147625#discussion_r757819941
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

Doesn't really need to be in a step by itself, could just have it run last in the same step as the other `git` commands.
