From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bintools-wrapper: support `lld`'s `-flavor` argument
Date: Wed, 12 Jul 2023 21:08:51 +0000
Message-ID: <231960.rc1261727316@nixpkgs.nixlore.dev>
In-Reply-To: <231960.patch.fc42aef2bf65@nixpkgs.nixlore.dev>
References: <231960@nixpkgs.nixlore.dev> <231960.patch.fc42aef2bf65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231960#discussion_r1261727316
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
> @@ -33,6 +33,22 @@ else
> [...]
> +if [[ ${#params[@]} -ge 2 ]] && [[ ${params[0]} == "-flavor" ]]; then
> +    # As per the link above, only `-flavor <flavor name>` is supported. Not
> +    # `--flavor`, `-flavor=...`, `/flavor:...`, etc.
> +    linkFlavor="${params[1]}"
> +    extraBefore=(-flavor "$linkFlavor" "${extraBefore[@]}")
> +
> +    params=("${params[@]:2}")
> +fi

See previous comment.
