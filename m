From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wkhtmltopdf-bin: add support for Linux
Date: Tue, 19 Jul 2022 16:13:50 +0000
Message-ID: <181407.rc924704331@nixpkgs.nixlore.dev>
In-Reply-To: <181407.rc920651296@nixpkgs.nixlore.dev>
References: <181407@nixpkgs.nixlore.dev> <181407.rc920651296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181407#discussion_r924704331
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/wkhtmltopdf-bin/default.nix b/pkgs/tools/graphics/wkhtmltopdf-bin/default.nix
> @@ -1,28 +1,81 @@
> [...]
> +      (getLib gcc-unwrapped)
> +      (getLib libjpeg8)
> +      (getLib libpng)
> +    ];
> +
> +    unpackPhase = "tar -xf $src";
> +
> +    installPhase = ''

I'm not sure that helps, but I'll go ahead and add the pre/post hooks.
