From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zsh: allow fqdn hostname output
Date: Sun, 26 Mar 2023 13:31:57 +0000
Message-ID: <223214.rc1148555638@nixpkgs.nixlore.dev>
In-Reply-To: <223214.rc1148520184@nixpkgs.nixlore.dev>
References: <223214@nixpkgs.nixlore.dev> <223214.rc1148520184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223214#discussion_r1148555638
X-GitHub-Login: Izorkin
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

Fixed.
