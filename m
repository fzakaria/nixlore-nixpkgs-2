From: "sheeaza" <sheeaza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update overrides.nix, compile leaderf vim plugin
Date: Sun, 17 Sep 2023 12:43:56 +0000
Message-ID: <255316.rc1328089597@nixpkgs.nixlore.dev>
In-Reply-To: <255316.rc1328023836@nixpkgs.nixlore.dev>
References: <255316@nixpkgs.nixlore.dev> <255316.rc1328023836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255316#discussion_r1328089597
X-GitHub-Login: sheeaza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1629,6 +1629,17 @@ self: super: {
> [...]
> +    buildInputs = [ python3 ];
> +    # rm */build/ to prevent dependencies on gcc
> +    # strip the *.so to keep files small
> +    buildPhase = ''
> +      patchShebangs .
> +      ./install.sh
> +      rm autoload/leaderf/fuzzyMatch_C/build/ -r
> +      find ./ -type f -name '*.so' -exec strip '{}' \; 2>/dev/null

The `./install.sh` script builds the libs in the $src dir, and there is no $out dir to leaderf plugin by default because there is no install phase to a vim plugin usually, but the fixup phase is done in $out dir.
So I thought there will be extra works if using fixup phase, like copying all the files to $out dir
