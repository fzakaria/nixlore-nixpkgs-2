From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: update repo.json with a new strategy to expire
Date: Tue, 09 May 2023 22:27:36 +0000
Message-ID: <227666.rc1189187947@nixpkgs.nixlore.dev>
In-Reply-To: <227666.rc1189133178@nixpkgs.nixlore.dev>
References: <227666@nixpkgs.nixlore.dev> <227666.rc1189133178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227666#discussion_r1189187947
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

In fact, I considered `cat` in the first place, and it took me a while to notice `ruby` cannot handle the STDIN from `cat`! The worst thing is that it doesn't raise an exception/error, the STDIN is just empty! My mental model is that `ruby` is slower than `cat`, so there's a back pressure, which non of them handled it, but when you load the entire data into RAM, there's no pressure and ruby can handle it. Let me know if there's any other way around.
