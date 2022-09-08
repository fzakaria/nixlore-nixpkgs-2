From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: add check-pc-files hook to check broken pc files
Date: Thu, 08 Sep 2022 18:52:03 +0000
Message-ID: <172347.rc966315875@nixpkgs.nixlore.dev>
In-Reply-To: <172347.rc966248618@nixpkgs.nixlore.dev>
References: <172347@nixpkgs.nixlore.dev> <172347.rc966248618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172347#discussion_r966315875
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

When there is a bug in your detection code it will be unconditionally break user builds. Some users may want to have "incorrect" files on purpose without having to workaround your code.
