From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labctl: init at 0.0.15
Date: Mon, 29 May 2023 15:51:03 +0000
Message-ID: <234679.rc1209430352@nixpkgs.nixlore.dev>
In-Reply-To: <234679.rc1208764782@nixpkgs.nixlore.dev>
References: <234679@nixpkgs.nixlore.dev> <234679.rc1208764782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234679#discussion_r1209430352
X-GitHub-Login: figsoda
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

I guess it's fine for now since it doesn't break anything, but please open a follow-up PR when you find out what went wrong

btw you might want to look into `compdef`, and the file might need to have something like `#compdef labctl` at the top
