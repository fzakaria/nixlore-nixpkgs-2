From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Tue, 26 Jan 2021 03:32:38 +0000
Message-ID: <109393.rc564195694@nixpkgs.nixlore.dev>
In-Reply-To: <109393.rc564123662@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.rc564123662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r564195694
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

The user is providing a file to your module and you are modifying it. You're assuming you have permissions to do so. You aren't stating the assumptions to the user. I can see this causing the service to fail leaving the user questioning why.

Leaving out the `user` and `group` option for now sounds like a good idea from what you have said. Easy enough to add it in later if you decide you want to 👍
