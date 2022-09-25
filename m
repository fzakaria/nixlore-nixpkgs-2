From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Sun, 25 Sep 2022 10:48:43 +0000
Message-ID: <192285.rc979389775@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc979285408@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc979285408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r979389775
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/akkoma/pleroma-fe/default.nix b/pkgs/servers/akkoma/pleroma-fe/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    oxipng
> +    nodePackages.svgo
> +  ];
> +
> +  # Build scripts assume to be used within a Git repository checkout
> +  patchPhase = ''
> +    sed -E -i \
> +      -e '/^let commitHash =/,/;$/clet commitHash = "${builtins.substring 0 7 src.rev}";' \

This expression should remove and replace all lines from `let commitHash =` until the first semicolon at the end of a line, replacing the complete statement.
