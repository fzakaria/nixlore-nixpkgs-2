From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add response file support when compiling with clang
Date: Fri, 26 Feb 2021 02:03:39 +0000
Message-ID: <112449.rc583333205@nixpkgs.nixlore.dev>
In-Reply-To: <112449.rc583319720@nixpkgs.nixlore.dev>
References: <112449@nixpkgs.nixlore.dev> <112449.rc583319720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112449#discussion_r583333205
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
> @@ -180,7 +180,18 @@ fi
> [...]
>  # Old bash workaround, see above.
> -exec @prog@ \
> -    ${extraBefore+"${extraBefore[@]}"} \
> -    ${params+"${params[@]}"} \
> -    ${extraAfter+"${extraAfter[@]}"}
> +
> +if (( "${NIX_CC_USE_RESPONSE_FILE:-@use_response_file_by_default@}" >= 1 )); then
> +    RESPONSE_FILE=$(mktemp)

I fully agree!
