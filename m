From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/editorconfig.yml: allow PRs to skip check [skip editorconfig]
Date: Thu, 02 Dec 2021 20:56:46 +0000
Message-ID: <148327.rc761459233@nixpkgs.nixlore.dev>
In-Reply-To: <148327.rc761455250@nixpkgs.nixlore.dev>
References: <148327@nixpkgs.nixlore.dev> <148327.rc761455250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148327#discussion_r761459233
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/editorconfig.yml b/.github/workflows/editorconfig.yml
> @@ -11,7 +11,7 @@ on:
>  jobs:
>    tests:
>      runs-on: ubuntu-latest
> -    if: github.repository_owner == 'NixOS'
> +    if: "github.repository_owner == 'NixOS' && !contains(github.event.pull_request.title, '[skip editorconfig]')"

I've updated this PR title with the skip, I don't see that it is any worse.
