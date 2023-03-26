From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zsh: allow fqdn hostname output
Date: Sun, 26 Mar 2023 12:43:29 +0000
Message-ID: <223214.rc1148547043@nixpkgs.nixlore.dev>
In-Reply-To: <223214.patch.9fdf7027cc20@nixpkgs.nixlore.dev>
References: <223214@nixpkgs.nixlore.dev> <223214.patch.9fdf7027cc20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223214#discussion_r1148547043
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/zsh/zsh.nix b/nixos/modules/programs/zsh/zsh.nix
> @@ -187,6 +187,9 @@ in
>              fpath=($p/share/zsh/site-functions $p/share/zsh/$ZSH_VERSION/functions $p/share/zsh/vendor-completions $fpath)
>          done
>  
> +        # Alternative method of determining short and full hostname.

I can confirm this issue exists on NixOS, but I do not think the zsh module is the right place to fix it.  From the source code of zsh, it sets `HOST` to the `nodename` of `uname`.

Do other distributions have this issue?  If not, how do they fix it or maybe our way of setting fqdn can be improved?
