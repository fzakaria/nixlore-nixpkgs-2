From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Support XDG-conformant paths for internal Nix files
Date: Mon, 22 Nov 2021 22:19:34 +0000
Message-ID: <146515.rc754677269@nixpkgs.nixlore.dev>
In-Reply-To: <146515.patch.fb9ee158db8e@nixpkgs.nixlore.dev>
References: <146515@nixpkgs.nixlore.dev> <146515.patch.fb9ee158db8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146515#discussion_r754677269
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/vim-utils.nix b/pkgs/misc/vim-plugins/vim-utils.nix
> @@ -69,8 +69,10 @@ Typical plugin files:
> [...]
>  this to your .vimrc should make most plugins work:
>  
> -  set rtp+=~/.nix-profile/share/vim-plugins/youcompleteme
> -  " or for p in ["youcompleteme"] | exec 'set rtp+=~/.nix-profile/share/vim-plugins/'.p | endfor
> +  set rtp+=~/.local/share/nix/profile/share/vim-plugins/youcompleteme
> +  " or for p in ["youcompleteme"] | exec 'set rtp+=~/.local/share/nix/profile/share/vim-plugins/'.p | endfor
> +
> +(you may need to replace ~/.local/share with whatever your XDG_DATA_HOME is)

```suggestion
  set rtp+=~/.local/state/nix/profile/share/vim-plugins/youcompleteme
  " or for p in ["youcompleteme"] | exec 'set rtp+=~/.local/state/nix/profile/share/vim-plugins/'.p | endfor

(you may need to replace ~/.local/share with whatever your XDG_STATE_HOME is)
```
