From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Mon, 25 Jan 2021 23:58:51 +0000
Message-ID: <109393.rc564123662@nixpkgs.nixlore.dev>
In-Reply-To: <109393.patch.35a9d23b82ca@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.patch.35a9d23b82ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r564123662
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bee.nix b/nixos/modules/services/networking/bee.nix
> @@ -0,0 +1,114 @@
> [...]
> +        #StateDirectory = "${cfg.settings.data-dir}";
> +      };
> +
> +      preStart = with cfg.settings; ''
> +        if ! test -f ${password-file}; then
> +          < /dev/urandom tr -dc _A-Z-a-z-0-9 2> /dev/null | head -c32 > ${password-file}
> +          chmod 0600 ${password-file}
> +          chown bee:bee ${password-file}

This command runs as the `bee` user, so the `chown` call isn't going to help much. The `chmod` is questionable as well.

I'll make note that in a future PR using the new [LoadCredential](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#LoadCredential=ID:PATH) functionality in `systemd` might be fun to implement :smile:
