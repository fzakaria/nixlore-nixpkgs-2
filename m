From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Backport action: permission fix
Date: Fri, 28 May 2021 15:52:51 +0000
Message-ID: <124760.rc641653253@nixpkgs.nixlore.dev>
In-Reply-To: <124760.rc641603989@nixpkgs.nixlore.dev>
References: <124760@nixpkgs.nixlore.dev> <124760.rc641603989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124760#discussion_r641653253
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

This would be somewhat safe against renaming of labels. Question is, do we need the labels because it is interesting to filter for them?
