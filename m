From: "tanshihaj" <tanshihaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Move user-defined -idirafter to the end of args
Date: Mon, 19 Sep 2022 11:41:58 +0000
Message-ID: <191903.rc974152796@nixpkgs.nixlore.dev>
In-Reply-To: <191903.patch.35ca3b80eda4@nixpkgs.nixlore.dev>
References: <191903@nixpkgs.nixlore.dev> <191903.patch.35ca3b80eda4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191903#discussion_r974152796
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
> @@ -135,6 +135,23 @@ source @out@/nix-support/add-hardening.sh
> [...]
> 
> +# Move all user-defined -idirafter from params to the extraAfter, so -idirafter with libs include
> +# paths will be defined before user-defined -idirafter
> +kept=()
> +n=0
> +while (( $n < ${#params[@]} )); do
> +    if [[ ${params[n]} =~ ^\-idirafter$ ]]; then
> +        extraAfter+=("${params[n]}" "${params[n+1]}")

I forget to check if `${params[n+1]}` exists - will fix it.
