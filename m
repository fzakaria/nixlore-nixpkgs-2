From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wkhtmltopdf-bin: add support for Linux
Date: Thu, 14 Jul 2022 18:12:44 +0000
Message-ID: <181407.rc921443813@nixpkgs.nixlore.dev>
In-Reply-To: <181407.rc920646096@nixpkgs.nixlore.dev>
References: <181407@nixpkgs.nixlore.dev> <181407.rc920646096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181407#discussion_r921443813
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/wkhtmltopdf-bin/default.nix b/pkgs/tools/graphics/wkhtmltopdf-bin/default.nix
> @@ -1,28 +1,81 @@
> [...]
> +      (getLib libpng)
> +    ];
> +
> +    unpackPhase = "tar -xf $src";
> +
> +    installPhase = ''
> +      mkdir -p $out
> +      cp -r usr/bin usr/include usr/lib usr/share $out/

I agree that we should split the package, I'll file a different PR just to keep the scope of this one manageable for me.
