From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] desktopToDarwinBundle: Patch Exec field codes
Date: Thu, 31 Mar 2022 13:51:40 +0000
Message-ID: <165112.rc839631010@nixpkgs.nixlore.dev>
In-Reply-To: <165112.rc833766015@nixpkgs.nixlore.dev>
References: <165112@nixpkgs.nixlore.dev> <165112.rc833766015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165112#discussion_r839631010
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh b/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh
> @@ -150,7 +150,16 @@ convertDesktopFile() {
> [...]
> +      local -r exec="$macOSExec"
> +    else
> +      local -r execRaw=$(getDesktopParam "${file}" "Exec")
> +      local -r exec="${execRaw// %[fFuUick]}"
> +      if [[ "$exec" != "$execRaw" ]]; then
> +        echo "desktopToDarwinBundle: Application bundles do not understand desktop entry field codes. Changed '$execRaw' to '$exec'."
> +      fi
> +    fi

Just pushed some commits handling each of the field codes. (And rebased on master while I was at it.)

I haven't added any special handling of `%f` or `%u`, so multiple arguments passed to such a program would simply silently be ignored. I'm not sure that's very nice behavior. Should we loop over `$@` and fork the program for each argument?
