From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: add tests
Date: Tue, 23 Mar 2021 01:36:53 +0000
Message-ID: <117285.rc599184955@nixpkgs.nixlore.dev>
In-Reply-To: <117285.patch.2509e18580b7@nixpkgs.nixlore.dev>
References: <117285@nixpkgs.nixlore.dev> <117285.patch.2509e18580b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117285#discussion_r599184955
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -299,6 +300,16 @@ self: super: {
> [...]
> +
> +    doInstallCheck = true;
> +    installCheckPhase = ''
> +      echo "Hello world"
> +      export HOME=$TMPDIR
> +      echo $HOME
> +      set -x
> +      ${neovim}/bin/nvim -n -u NONE -i NONE -V1 -E --cmd "set rtp+=$out/share/vim-plugins/minimap-vim" --cmd "set loadplugins" -c "MinimapToggle"  +quit!

Why are we using neovim to test?
