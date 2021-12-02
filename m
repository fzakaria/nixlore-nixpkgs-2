From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/editorconfig.yml: allow PRs to skip check [skip editorconfig]
Date: Thu, 02 Dec 2021 20:50:14 +0000
Message-ID: <148327.rc761455250@nixpkgs.nixlore.dev>
In-Reply-To: <148327.patch.8d9e91af17ae@nixpkgs.nixlore.dev>
References: <148327@nixpkgs.nixlore.dev> <148327.patch.8d9e91af17ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148327#discussion_r761455250
X-GitHub-Login: alyssais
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

Can this be a label?  I think it would make PRs difficult to skim if it was part oy the title.
