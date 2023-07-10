From: "luiswirth" <luiswirth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openocd-rp2040: init at version 0.12.0
Date: Mon, 10 Jul 2023 21:04:18 +0000
Message-ID: <179713.rc1258914057@nixpkgs.nixlore.dev>
In-Reply-To: <179713.rc1246876321@nixpkgs.nixlore.dev>
References: <179713@nixpkgs.nixlore.dev> <179713.rc1246876321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179713#discussion_r1258914057
X-GitHub-Login: luiswirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/openocd-rp2040/default.nix b/pkgs/development/embedded/openocd-rp2040/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  postInstall = lib.optionalString stdenv.isLinux ''
> +    mkdir -p "$out/etc/udev/rules.d"
> +    rules="$out/share/openocd/contrib/60-openocd.rules"
> +    if [ ! -f "$rules" ]; then
> +        echo "$rules is missing, must update the Nix file."
> +        exit 1
> +    fi

I'm doing this to match https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/embedded/openocd/default.nix

They have these lines of code and they also make sense for the rp2040 fork, so I would be inclined to do it the same way as they do. In general I would like to copy their code as much as possible, since the openocd derivation is better maintained than this openocd-rp2040 one.
