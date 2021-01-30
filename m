From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Sat, 30 Jan 2021 17:16:14 +0000
Message-ID: <105026.rc567277829@nixpkgs.nixlore.dev>
In-Reply-To: <105026.rc530971729@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev> <105026.rc530971729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#discussion_r567277829
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
> @@ -204,7 +224,11 @@ fi
> [...]
>  # Old bash workaround, see above.
> -exec @prog@ \
> +@prog@ \
>      ${extraBefore+"${extraBefore[@]}"} \
>      ${params+"${params[@]}"} \
>      ${extraAfter+"${extraAfter[@]}"}
> +
> +if [ -e "@out@/nix-support/post-link-hook" ]; then

How does this interact with stripping binaries? Don't signatures cover the whole binaries? (I am just driving by and reading through the comments)
