From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: update repo.json with a new strategy to expire
Date: Tue, 09 May 2023 21:07:51 +0000
Message-ID: <227666.rc1189133178@nixpkgs.nixlore.dev>
In-Reply-To: <227666.patch.331097278592@nixpkgs.nixlore.dev>
References: <227666@nixpkgs.nixlore.dev> <227666.patch.331097278592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227666#discussion_r1189133178
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/mkrepo.sh b/pkgs/development/mobile/androidenv/mkrepo.sh
> @@ -6,14 +6,16 @@ set -e
>  pushd "$(dirname "$0")" &>/dev/null || exit 1
>  
>  echo "Writing repo.json" >&2
> -ruby mkrepo.rb \
> +REPO_JSON="$(cat ./repo.json)"
> +echo $REPO_JSON | ruby mkrepo.rb \

```suggestion
cat ./repo.json | ruby mkrepo.rb \
```
