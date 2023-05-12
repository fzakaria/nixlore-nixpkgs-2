From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: update repo.json with a new strategy to expire
Date: Fri, 12 May 2023 15:04:12 +0000
Message-ID: <227666.rc1192492493@nixpkgs.nixlore.dev>
In-Reply-To: <227666.rc1189133178@nixpkgs.nixlore.dev>
References: <227666@nixpkgs.nixlore.dev> <227666.rc1189133178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227666#discussion_r1192492493
X-GitHub-Login: hadilq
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

After I noticed what's `sponge`, that @SuperSandro2000 suggested below, I could fix it in https://github.com/NixOS/nixpkgs/pull/227666/commits/de2679819e0ab01b9488b151efe4a2d433f1fa25. So in the end, it was not the Ruby problem, but bash is to blame! Thanks @SuperSandro2000.
