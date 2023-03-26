From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zsh: allow fqdn hostname output
Date: Sun, 26 Mar 2023 10:01:17 +0000
Message-ID: <223214.rc1148520184@nixpkgs.nixlore.dev>
In-Reply-To: <223214.patch.9fdf7027cc20@nixpkgs.nixlore.dev>
References: <223214@nixpkgs.nixlore.dev> <223214.patch.9fdf7027cc20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223214#discussion_r1148520184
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
> +        HOST=`getent hosts 127.0.0.2 | awk '{print $2}'`

I'm no zsh expert.  Is it suitable to be in zshenv?  It seems it is for interactive use only. If so, it should be in zshrc.
