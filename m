From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labctl: init at 0.0.15
Date: Mon, 29 May 2023 15:48:03 +0000
Message-ID: <234679.rc1209428673@nixpkgs.nixlore.dev>
In-Reply-To: <234679.rc1208764782@nixpkgs.nixlore.dev>
References: <234679@nixpkgs.nixlore.dev> <234679.rc1208764782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234679#discussion_r1209428673
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/labctl/default.nix b/pkgs/tools/networking/labctl/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    "-X=github.com/labctl/labctl/app.date=1970-01-01T00:00:00Z"
> +  ];
> +
> +  postInstall = ''
> +    local INSTALL="$out/bin/labctl"
> +    installShellCompletion --cmd labctl \
> +      --bash <(echo "complete -C $INSTALL labctl") \
> +      --zsh <(echo "complete -o nospace -C $INSTALL labctl")

ahhh no, I said it currently seems broken

>  zsh seems broken their because it dosn't exececute the command, executing the content of the file in ${waypoint}/share/zsh/site-functions/_labctl works fine and makes completion work.
