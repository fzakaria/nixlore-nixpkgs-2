From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Backport action: permission fix
Date: Fri, 28 May 2021 15:19:04 +0000
Message-ID: <124760.rc641631152@nixpkgs.nixlore.dev>
In-Reply-To: <124760.rc641603989@nixpkgs.nixlore.dev>
References: <124760@nixpkgs.nixlore.dev> <124760.rc641603989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124760#discussion_r641631152
X-GitHub-Login: domenkozar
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

There's no API requests issued here from the action conditionals, it's using the built-in engine that doesn't have the restriction.

It will only be triggered in two cases:

- pull request is merged and backport label is already applied
- pull requests is merged and then a label is applied (should be rare)
