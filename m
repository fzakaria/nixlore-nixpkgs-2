From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openocd-rp2040: init at version 0.12.0
Date: Tue, 11 Jul 2023 20:46:06 +0000
Message-ID: <179713.rc1260263094@nixpkgs.nixlore.dev>
In-Reply-To: <179713.rc1246876321@nixpkgs.nixlore.dev>
References: <179713@nixpkgs.nixlore.dev> <179713.rc1246876321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179713#discussion_r1260263094
X-GitHub-Login: Janik-Haag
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

fair enough
