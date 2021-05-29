From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Backport action: permission fix
Date: Sat, 29 May 2021 01:15:12 +0000
Message-ID: <124760.rc641869487@nixpkgs.nixlore.dev>
In-Reply-To: <124760.rc641603989@nixpkgs.nixlore.dev>
References: <124760@nixpkgs.nixlore.dev> <124760.rc641603989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124760#discussion_r641869487
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
> @@ -1,17 +1,18 @@
>  name: Backport
>  on:
> -  pull_request:
> -    types: [closed]
> +  pull_request_target:
> +    types: [closed, labeled]

It was already restricted to committers. The label by itself was a no-op but a committer merging a PR with the label counted as approval of the backport.
