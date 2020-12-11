From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Haskell shell completion
Date: Fri, 11 Dec 2020 01:52:31 +0000
Message-ID: <106591.rc540631174@nixpkgs.nixlore.dev>
In-Reply-To: <106591.patch.7380b0791078@nixpkgs.nixlore.dev>
References: <106591@nixpkgs.nixlore.dev> <106591.patch.7380b0791078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106591#discussion_r540631174
X-GitHub-Login: cdepillabout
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

What does `${!outputBin}` do here?  Is it more appropriate than `${out}`?
