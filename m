From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CODEOWNERS: add jonringer for all backport PRs
Date: Mon, 07 Feb 2022 10:37:45 +0000
Message-ID: <158267.rc800521438@nixpkgs.nixlore.dev>
In-Reply-To: <158267.patch.7a771785d60c@nixpkgs.nixlore.dev>
References: <158267@nixpkgs.nixlore.dev> <158267.patch.7a771785d60c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158267#discussion_r800521438
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -7,6 +7,9 @@
>  # For documentation on this file, see https://help.github.com/articles/about-codeowners/
>  # Mentioned users will get code review requests.
>  
> +# Release managers, release branch only
> +/ @jonringer

From the [example in the docs](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/about-code-owners#example-of-a-codeowners-file) seems this should be `*` instead of `/`.

> Ensure that all backport PRs are getting merged.

Last match takes precedence so you still won't get a notification if a PR only touches something that is listed below this.

Could add yourself here to be cc'ed for auto backports:
https://github.com/NixOS/nixpkgs/blob/1c239a1c4f4ed444444576827e857b0582cb970d/.github/workflows/backport.yml#L25-L29
