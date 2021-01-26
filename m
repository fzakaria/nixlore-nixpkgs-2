From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Tue, 26 Jan 2021 01:29:41 +0000
Message-ID: <109393.rc564154869@nixpkgs.nixlore.dev>
In-Reply-To: <109393.rc564123662@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.rc564123662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r564154869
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

re user/group config (i cannot answer up there): yes, i'm interested. i was also planning to look into adding that eventually, but only somewhere down the road, when i have some more experience with nix.

at first i was aiming for simplicity and clarity, and least deviation from upstream.
