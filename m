From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: give the choice to wrap startup commands (to set packpath, rtp, providers etc) or add them to initrc
Date: Fri, 16 Dec 2022 01:08:45 +0000
Message-ID: <205932.rc1050279449@nixpkgs.nixlore.dev>
In-Reply-To: <205932.patch.5fc7e68bda6f@nixpkgs.nixlore.dev>
References: <205932@nixpkgs.nixlore.dev> <205932.patch.5fc7e68bda6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205932#discussion_r1050279449
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -27,23 +28,43 @@ let
>      # set to false if you want to control where to save the generated config
>      # (e.g., in ~/.config/init.vim or project/.nvimrc)
>      , wrapRc ? true
> +    # if yes, pass startupCommands as `--cmd` arguments to neovim
> +    # if false, inline the commands in the generated initrc
> +    , wrapStartupCommands ? true

does that mean `startupCommands` would be in lua if true and in vim if false?
