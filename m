From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update overrides.nix, compile leaderf vim plugin
Date: Sun, 17 Sep 2023 19:03:17 +0000
Message-ID: <255316.rc1328131646@nixpkgs.nixlore.dev>
In-Reply-To: <255316.rc1328023836@nixpkgs.nixlore.dev>
References: <255316@nixpkgs.nixlore.dev> <255316.rc1328023836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255316#discussion_r1328131646
X-GitHub-Login: figsoda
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

`buildVimPluginFrom2Nix` copies all the files to `$out`, so you shouldn't need to do anything other than setting `stripDebugList`

an issue with the current approach is that it may only work on linux because of the `.so` extension, if you amend the commit message to be `vimPlugins.LeaderF: ...`, ofborg should try to build it on a bunch of platforms
