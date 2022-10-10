From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parsec-bin: init at 150_28
Date: Mon, 10 Oct 2022 20:28:05 +0000
Message-ID: <194656.rc991618959@nixpkgs.nixlore.dev>
In-Reply-To: <194656.patch.fd41bc31b8cf@nixpkgs.nixlore.dev>
References: <194656@nixpkgs.nixlore.dev> <194656.patch.fd41bc31b8cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194656#discussion_r991618959
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/parsec/bin.nix b/pkgs/applications/misc/parsec/bin.nix
> @@ -0,0 +1,81 @@
> [...]
> +    libXrandr
> +  ];
> +
> +  prepareParsec = ''
> +    if [[ ! -e ~/.parsec/appdata.json ]]; then
> +      mkdir -p ~/.parsec
> +      cp -r --no-preserve=mode,ownership,timestamps ${placeholder "out"}/share/parsec/skel/* ~/.parsec/
> +    fi

Can you change `~` to `$HOME`? Also, please properly quote everything, since we different from `/nix/store` we can't assume that there will be no spaces between the path.
