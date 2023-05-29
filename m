From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labctl: init at 0.0.15
Date: Mon, 29 May 2023 02:04:37 +0000
Message-ID: <234679.rc1208764782@nixpkgs.nixlore.dev>
In-Reply-To: <234679.patch.d875bcb2921e@nixpkgs.nixlore.dev>
References: <234679@nixpkgs.nixlore.dev> <234679.patch.d875bcb2921e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234679#discussion_r1208764782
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

that doesn't look right, is this how zsh completions are supposed to be added?
