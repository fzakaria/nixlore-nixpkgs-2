From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coding-conventions: include the preceding upstream version
Date: Sun, 02 Jul 2023 16:49:27 +0000
Message-ID: <234201.rc1249625127@nixpkgs.nixlore.dev>
In-Reply-To: <234201.rc1249423466@nixpkgs.nixlore.dev>
References: <234201@nixpkgs.nixlore.dev> <234201.rc1249423466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234201#discussion_r1249625127
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -220,7 +220,9 @@ There are a few naming guidelines:
>  
>  - The `version` attribute _must_ start with a digit e.g`"0.3.1rc2".
>  
> -- If a package is not a release but a commit from a repository, then the `version` attribute _must_ be the date of that (fetched) commit. The date _must_ be in `"unstable-YYYY-MM-DD"` format.
> +- If a package is a commit from a repository without a version assigned, then the `version` attribute _should_ be the latest upstream version preceding that commit, followed by `-unstable-` and the date of the (fetched) commit. The date _must_ be in `"YYYY-MM-DD"` format.
> +
> +Example: Given a project had its latest releases `2.2` in November 2021, and `3.0` in January 2022, a commit authored on March 15, 2022 for an upcoming bugfix release `2.2.1` would have `version = "2.2-unstable-2022-03-15"`.

I am running a lot into situations where authors do not set the version number correct and suggesting the old format is trivial while the new one requires several extra steps I need to take to make sure the suggestion is correct.

Under those conditions I cannot just trust authors to set this correct and I think having wrong information is more harmful than not having that information at all.
