From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] desktopToDarwinBundle: Patch Exec field codes
Date: Wed, 23 Mar 2022 22:15:37 +0000
Message-ID: <165112.rc833766015@nixpkgs.nixlore.dev>
In-Reply-To: <165112.patch.261b73652131@nixpkgs.nixlore.dev>
References: <165112@nixpkgs.nixlore.dev> <165112.patch.261b73652131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165112#discussion_r833766015
X-GitHub-Login: reckenrode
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

Rather than strips these out, would it make more sense to implement these script according to the spec?

In particular, `%i`, `%c`, and `%k` should be pretty straight forward translations. `%i`/`%u` and `%I`/`%U` seem like they could be replaced by `"$1"` and `"$@"` respectively, but I don’t know whether that would be the right approach on macOS.
