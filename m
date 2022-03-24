From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] desktopToDarwinBundle: Patch Exec field codes
Date: Thu, 24 Mar 2022 18:19:57 +0000
Message-ID: <165112.rc834601756@nixpkgs.nixlore.dev>
In-Reply-To: <165112.patch.261b73652131@nixpkgs.nixlore.dev>
References: <165112@nixpkgs.nixlore.dev> <165112.patch.261b73652131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165112#discussion_r834601756
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh b/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh
> @@ -150,7 +150,16 @@ convertDesktopFile() {
> [...]
> +    local -r macOSExec=$(getDesktopParam "${file}" "X-macOS-Exec")
> +    if [[ "$macOSExec" ]]; then
> +      local -r exec="$macOSExec"
> +    else
> +      local -r execRaw=$(getDesktopParam "${file}" "Exec")
> +      local -r exec="${execRaw// %[fFuUick]}"
> +      if [[ "$exec" != "$execRaw" ]]; then
> +        echo "desktopToDarwinBundle: Application bundles do not understand desktop entry field codes. Changed '$execRaw' to '$exec'."

Should we consider `exit 1` here to stop the build?  My concern is that this message may get lost and then we would be executing something that isn't intended.
