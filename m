From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maintainers/scripts: Lint check-maintainer-github-handles.sh
Date: Sat, 18 Dec 2021 08:37:17 +0000
Message-ID: <147424.rc771800590@nixpkgs.nixlore.dev>
In-Reply-To: <147424.rc762495996@nixpkgs.nixlore.dev>
References: <147424@nixpkgs.nixlore.dev> <147424.rc762495996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147424#discussion_r771800590
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/check-maintainer-github-handles.sh b/maintainers/scripts/check-maintainer-github-handles.sh
> @@ -4,20 +4,19 @@
>  # Example how to work with the `lib.maintainers` attrset.
>  # Can be used to check whether all user handles are still valid.
> 
> -set -e
> -
> -# nixpkgs='<nixpkgs>'
> -# if [ -n "$1" ]; then
> +set -o errexit -o noclobber -o nounset -o pipefail

> How can something more explicit be harder to understand, unless you've only ever seen the abbreviation?

That answers itself. If you only ever have seen the short variant you don't know it.

> Someone with no experience of either is going to find the longer option easier to read than the abbreviation, and might even get an inkling of what it actually means when seeing more than a single character.

The bash options are not self describing and someone having no experience will not understand either.

> It is easy to search for the long version using a search engine

Since I am not the only person using the short options you will find a lot of results when searching https://www.google.com/search?q=set+-euo+pipefail

> or man bash. The single character abbreviation, not so much.

Thats true. The bash man page is just to long.
