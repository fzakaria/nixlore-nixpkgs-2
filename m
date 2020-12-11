From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Haskell shell completion
Date: Fri, 11 Dec 2020 09:56:26 +0000
Message-ID: <106591.rc540826263@nixpkgs.nixlore.dev>
In-Reply-To: <106591.rc540631174@nixpkgs.nixlore.dev>
References: <106591@nixpkgs.nixlore.dev> <106591.rc540631174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106591#discussion_r540826263
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/lib.nix b/pkgs/development/haskell-modules/lib.nix
> @@ -414,13 +414,13 @@ rec {
>    */
>    generateOptparseApplicativeCompletion = exeName: pkg: overrideCabal pkg (drv: {
>      postInstall = (drv.postInstall or "") + ''
> -      bashCompDir="$out/share/bash-completion/completions"
> -      zshCompDir="$out/share/zsh/vendor-completions"
> -      fishCompDir="$out/share/fish/vendor_completions.d"
> +      bashCompDir="''${!outputBin}/share/bash-completion/completions"

`$bin` is just the `bin` output store path e.g `/nix/store/...-niv-1.0-bin`, `$bin/bin` is the "FHS" bin directory inside the separate bin output `/nix/store/...-niv-1.0-bin/bin`.

I'll also point out that the `bin` output isn't limited to having only a `bin` directory. It makes sense to have supporting files like this in the same output. A `data` or `share` output is not helpful because it's only used in conjunction with `bin`, negating potential closure size benefits and doing so creates a risk of creating a reference cycle in the output, which is not allowed.
