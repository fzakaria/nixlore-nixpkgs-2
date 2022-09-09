From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: add check-pc-files hook to check broken pc files
Date: Fri, 09 Sep 2022 15:48:36 +0000
Message-ID: <172347.rc967224656@nixpkgs.nixlore.dev>
In-Reply-To: <172347.rc966248618@nixpkgs.nixlore.dev>
References: <172347@nixpkgs.nixlore.dev> <172347.rc966248618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172347#discussion_r967224656
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/check-pc-files.sh b/pkgs/development/tools/build-managers/cmake/check-pc-files.sh
> @@ -0,0 +1,18 @@
> [...]
> +            echo "Please see https://github.com/NixOS/nixpkgs/issues/144170 for more details."
> +            exit 1
> +            } 1>&2
> +        fi
> +    done < <(find "${!outputDev}" -iname "*.pc" -print0)
> +}
> +
> +postFixupHooks+=(cmakePcfileCheckPhase)

Well, I don't think I know enough about pkg-config to know if this is a robust pattern. If you are sure, go ahead.
