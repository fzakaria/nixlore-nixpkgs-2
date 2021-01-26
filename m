From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Tue, 26 Jan 2021 01:23:59 +0000
Message-ID: <109393.rc564153066@nixpkgs.nixlore.dev>
In-Reply-To: <109393.rc564123662@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.rc564123662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r564153066
X-GitHub-Login: attila-lendvai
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

makes sense, i'm deleting the chown. but why is the chmod questionable? shall we leave it to the user to specify the proper group, and if the file is group-readable, then it's his mistake? i have no idea what the default umask is there.
