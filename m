From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Thu, 26 Nov 2020 11:44:23 +0000
Message-ID: <105026.rc530971729@nixpkgs.nixlore.dev>
In-Reply-To: <105026.patch.15637fe62148@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev> <105026.patch.15637fe62148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#discussion_r530971729
X-GitHub-Login: thefloweringash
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

This is a hook to sign everything the linker produces, without putting explicit signing references in the general linker wrapper.
