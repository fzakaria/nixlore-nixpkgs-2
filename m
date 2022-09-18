From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] neovimUtils: put optional plugins in incorrect folder
Date: Sun, 18 Sep 2022 19:31:18 +0000
Message-ID: <191733.rc973765555@nixpkgs.nixlore.dev>
In-Reply-To: <191733.patch.6f9683d5b854@nixpkgs.nixlore.dev>
References: <191733@nixpkgs.nixlore.dev> <191733.patch.6f9683d5b854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191733#discussion_r973765555
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/tests/default.nix b/pkgs/applications/editors/neovim/tests/default.nix
> @@ -222,4 +222,27 @@ rec {
>      export HOME=$TMPDIR
>      ${nvimWithLuaPackages}/bin/nvim -i NONE --noplugin -es
>    '';
> +
> +  # nixpkgs should install optional packages in the opt folder
> +  nvim_with_opt_plug = neovim.override {

please dont use "plug" as it reminds of "vim-plug" for which I've removed support recently. You can use full name "nvimWithOptionalPlugins" (tests are a mess of snake and camel case, I dont really care either way ^^'')
