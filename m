From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Tue, 02 Feb 2021 13:17:43 +0000
Message-ID: <105026.rc568593017@nixpkgs.nixlore.dev>
In-Reply-To: <105026.rc530971729@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev> <105026.rc530971729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#discussion_r568593017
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

Any modification of the binary, including `strip` and `install_name_tool` will cause the signature to be invalid. However, upstream's versions of these tools recreate a valid signature. To be like upstream, I've also wrapped `strip` and `install_name_tool` to recreate valid signatures. One of the todo list: add a similar wrapper for `remove-references-to`, which is valid to call on a binary. This is probably the correct solution to https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-751163086. The current version will have broken this again (sorry @bobrik!).

Initially I used a fixup phase hook, which generally worked, but ran into a few cases that needed extra work. `meson`, for example, calls `install_name_tool` internally on binaries that are then executed to generate caches in some package. I initially patched `meson` to call `codesign` again, but I think wrapping is more correct. I also had to be very carefully to the signing hook run last in the fixup phase, which seems to run before `postFixup`.
