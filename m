From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Backport action: permission fix
Date: Fri, 28 May 2021 15:13:56 +0000
Message-ID: <124760.rc641627555@nixpkgs.nixlore.dev>
In-Reply-To: <124760.rc641603989@nixpkgs.nixlore.dev>
References: <124760@nixpkgs.nixlore.dev> <124760.rc641603989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124760#discussion_r641627555
X-GitHub-Login: mweinelt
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

Again, not sure, but do these `labeled` events trigger something that is counted against our API usage limit?

> API requests - You can execute up to 1000 API requests in an hour across all actions within a repository. If exceeded, additional API calls will fail, which might cause jobs to fail.

https://docs.github.com/en/actions/reference/usage-limits-billing-and-administration
