From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maintainers/scripts: Lint check-maintainer-github-handles.sh
Date: Sun, 05 Dec 2021 00:59:15 +0000
Message-ID: <147424.rc762495996@nixpkgs.nixlore.dev>
In-Reply-To: <147424.patch.6c09f1e50f5e@nixpkgs.nixlore.dev>
References: <147424@nixpkgs.nixlore.dev> <147424.patch.6c09f1e50f5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147424#discussion_r762495996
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

That is so explicit that most people will not know what this means. I guess:

errexit is -e and nounset is -u?
