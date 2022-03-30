From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] desktopToDarwinBundle: Patch Exec field codes
Date: Wed, 30 Mar 2022 22:04:04 +0000
Message-ID: <165112.rc839004326@nixpkgs.nixlore.dev>
In-Reply-To: <165112.rc833766015@nixpkgs.nixlore.dev>
References: <165112@nixpkgs.nixlore.dev> <165112.rc833766015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165112#discussion_r839004326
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

I concur that it's better to actually implement the field codes we can.
DEs are supposed to do something smart like spawn a process for every selected file when launching a selection using a desktop entry with `%f`/`%u`. Should we emulate this in the wrapper script? Rather than simply using `$1` we'd have to fork for every argument passed or something.
