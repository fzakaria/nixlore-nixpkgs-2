From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Haskell shell completion
Date: Fri, 11 Dec 2020 09:35:07 +0000
Message-ID: <106591.rc540812580@nixpkgs.nixlore.dev>
In-Reply-To: <106591.rc540631174@nixpkgs.nixlore.dev>
References: <106591@nixpkgs.nixlore.dev> <106591.rc540631174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106591#discussion_r540812580
X-GitHub-Login: maralorn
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

I am sorry, that I ask stupid questions here, but I am curious about that variable and the manual didn’t enlighten me.
I know what `$out` does, but how would `$bin` look like in which kind of derivations is ${outputBin} = $bin?
For my uninformed eyes the $bin/bin/... in this change looks like a potential bug.
