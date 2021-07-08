From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GHA: add basic eval checks
Date: Thu, 08 Jul 2021 09:16:30 +0000
Message-ID: <129427.rc666018146@nixpkgs.nixlore.dev>
In-Reply-To: <129427.patch.7904fffeefcd@nixpkgs.nixlore.dev>
References: <129427@nixpkgs.nixlore.dev> <129427.patch.7904fffeefcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129427#discussion_r666018146
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/basic-eval.yml b/.github/workflows/basic-eval.yml
> @@ -0,0 +1,20 @@
> [...]
> +  push:
> +    branches:
> +     - master
> +     - release-**
> +jobs:
> +  tests:
> +    runs-on: ubuntu-latest
> +    # we don't limit this action to only NixOS repo since the checks are cheap and useful developer feedback

I don't agree with this one. Normally when the tarball does not build on hydra the error messages are always very cryptic or do not display any helpful information at all. So far I was not able to fix any of those build failures on hydra when they blocked a channel advancement and I think my nix knowledge is above average and I should be able to fix that or at least diagnose the problem.
