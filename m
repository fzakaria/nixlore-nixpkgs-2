From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.tmux-fzf: init at unstable-2020-11-12
Date: Fri, 13 Nov 2020 09:07:49 +0000
Message-ID: <95275.rc522817362@nixpkgs.nixlore.dev>
In-Reply-To: <95275.patch.b6340e5030cd@nixpkgs.nixlore.dev>
References: <95275@nixpkgs.nixlore.dev> <95275.patch.b6340e5030cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95275#discussion_r522817362
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -377,6 +377,17 @@ in rec {
>      };
>    };
>  
> +  tmux-fzf = mkDerivation {
> +    pluginName = "tmux-fzf";

:raising_hand:  Since `tmux-fzf` expects `fzf` to be available at runtime, we need to patch *[scripts/.fzf-tmux](https://github.com/sainnhe/tmux-fzf/blob/570f8baff3cb176d7339eb42cddc98e5695458f7/scripts/.fzf-tmux#L20)* to look for the executable in the nix store. You can find examples of this in `postInstall` hooks inside this file.
