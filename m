From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] desktopToDarwinBundle: Patch Exec field codes
Date: Fri, 25 Mar 2022 08:24:22 +0000
Message-ID: <165112.rc835047700@nixpkgs.nixlore.dev>
In-Reply-To: <165112.rc834601756@nixpkgs.nixlore.dev>
References: <165112@nixpkgs.nixlore.dev> <165112.rc834601756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165112#discussion_r835047700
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

Agreed.  To be fair, I hadn't looked up the spec on what these flags mean.  Having read through then now, I don't think they're applicable to MacOS.
