From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] De-lint lib/tests scripts
Date: Fri, 26 Nov 2021 05:01:48 +0000
Message-ID: <147412.rc757230112@nixpkgs.nixlore.dev>
In-Reply-To: <147412.rc757191521@nixpkgs.nixlore.dev>
References: <147412@nixpkgs.nixlore.dev> <147412.rc757191521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147412#discussion_r757230112
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
> @@ -13,126 +16,121 @@ fail=0
> [...]
> -    shift;
> -    local script="import ./default.nix { modules = [ $@ ];}"
> +    shift
> +    local script="import ./default.nix { modules = [ $* ];}"
>      echo 2>&1 "$ nix-instantiate -E '$script' -A '$attr' --eval-only"
> -    evalConfig "$attr" "$@"
> -    fail=$((fail + 1))
> +    evalConfig "$attr" "$@" || true

> Did you only check the bash file? Maybe nix stdenv or so set it before running the script?

It's probably good not to rely on state outside of this script. But also the script has a shebang line, indicating that it should be run in its own interpreter instance.
