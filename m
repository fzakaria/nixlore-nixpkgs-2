From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cmake: make check-pc-files hook also check .cmake files
Date: Mon, 07 Aug 2023 11:19:03 +0000
Message-ID: <247474.rc1285731619@nixpkgs.nixlore.dev>
In-Reply-To: <247474.rc1285260961@nixpkgs.nixlore.dev>
References: <247474@nixpkgs.nixlore.dev> <247474.rc1285260961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247474#discussion_r1285731619
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/check-improper-prefix-hook.sh b/pkgs/development/tools/build-managers/cmake/check-improper-prefix-hook.sh
> @@ -12,7 +12,7 @@ cmakePcfileCheckPhase() {
> [...]
>              } 1>&2
>          fi
> -    done < <(find "${!outputDev}" -iname "*.pc" -print0)
> +    done < <(find "${!outputDev}" -regextype posix-extended -iregex '.*\.(pc|cmake)' -print0)
>  }
> 
> -postFixupHooks+=(cmakePcfileCheckPhase)
> +postFixupHooks+=(cmakeImproperPrefixUsageCheckPhase)

Fine. I was just trying to understand it.
