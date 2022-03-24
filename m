From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] desktopToDarwinBundle: Patch Exec field codes
Date: Thu, 24 Mar 2022 18:50:54 +0000
Message-ID: <165112.rc834625957@nixpkgs.nixlore.dev>
In-Reply-To: <165112.rc834601756@nixpkgs.nixlore.dev>
References: <165112@nixpkgs.nixlore.dev> <165112.rc834601756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165112#discussion_r834625957
X-GitHub-Login: toonn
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

Well, we don't want to stop the build. Usually you want to just drop the field codes because macOS doesn't support anything similar AFAIK. Only the distinction between `%f` and `%u`, kind of, through UTIs associated to an application.
