From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjpeg: modernize
Date: Mon, 26 Jul 2021 01:37:04 +0000
Message-ID: <131530.rc676239226@nixpkgs.nixlore.dev>
In-Reply-To: <131530.patch.6f8845d30dc8@nixpkgs.nixlore.dev>
References: <131530@nixpkgs.nixlore.dev> <131530.patch.6f8845d30dc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131530#discussion_r676239226
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libjpeg/default.nix b/pkgs/development/libraries/libjpeg/default.nix
> @@ -1,23 +1,34 @@
> [...]
> +    ln -s $libtool/bin/libtool .
> +    cp $libtool/share/libtool/config.guess .
> +    cp $libtool/share/libtool/config.sub .
> +  '';
> +
> +  preInstall = ''
> +    mkdir -p $out/bin $out/lib $out/include $out/man/man1
> +  '';

builder.sh was never referenced by default.nix (https://github.com/NixOS/nixpkgs/blob/f1c8cbed524b756abd2cca366dbd06d9e224be77/pkgs/development/libraries/libjpeg/62.nix), why do you add this, it can't possibly work
