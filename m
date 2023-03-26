From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zsh: allow fqdn hostname output
Date: Sun, 26 Mar 2023 13:19:42 +0000
Message-ID: <223214.rc1148553374@nixpkgs.nixlore.dev>
In-Reply-To: <223214.rc1148547043@nixpkgs.nixlore.dev>
References: <223214@nixpkgs.nixlore.dev> <223214.rc1148547043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223214#discussion_r1148553374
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

I asked on their IRC channel, they recommended using a variable and putting the result of the `hostname -f` command into it.
But the `hostname -f` command does not work for us. For correct working it is necessary to disable the `nscd` service.
The `$HOST` variable is not used elsewhere, so I just overwrote it.

> Do other distributions have this issue? If not, how do they fix it or maybe our way of setting fqdn can be improved?

Checked on Ubuntu, doesn't work either.
Previously, the FQDN name was taken from the /etc/hostname file. Now it doesn't work.
