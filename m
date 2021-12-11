From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] fetchurl: Support URLs with spaces in them
Date: Sat, 11 Dec 2021 17:32:09 +0000
Message-ID: <146118.rc767175898@nixpkgs.nixlore.dev>
In-Reply-To: <146118.patch.ca893a86f427@nixpkgs.nixlore.dev>
References: <146118@nixpkgs.nixlore.dev> <146118.patch.ca893a86f427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146118#discussion_r767175898
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
> @@ -120,18 +125,17 @@ for url in $urls; do
> [...]
>              for url3 in $mirrors; do
> -                urls2="$urls2 $url3$fileName";
> +                urls2+=("$url3$fileName")
>              done
>          fi
>      fi
>  done
> -urls="$urls2"

Could you keep the assignment, or perhaps `set -u` and delete the old array?
Having to use `url2` seems like a mistake waiting to happen.
