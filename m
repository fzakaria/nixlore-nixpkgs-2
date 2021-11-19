From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retroarch: 1.9.2 -> 1.9.13.2
Date: Fri, 19 Nov 2021 14:07:54 +0000
Message-ID: <146577.rc753218509@nixpkgs.nixlore.dev>
In-Reply-To: <146577.patch.c8304d130f64@nixpkgs.nixlore.dev>
References: <146577@nixpkgs.nixlore.dev> <146577.patch.c8304d130f64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146577#discussion_r753218509
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/retroarch/default.nix b/pkgs/misc/emulators/retroarch/default.nix
> @@ -1,53 +1,102 @@
> [...]
> +    # `$XDG_CONFIG_HOME/retroarch/retroarch.cfg` file
> +    ./fix-config.patch
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace retroarch.cfg \
> +      --replace "@libretro_directory@" "$out/lib" \
> +      --replace "@libretro_info_path@" "$out/share/libretro/info" \

I tried to use `substituteAll` instead, however I need to reference `out`.

Using `placeholder "out"` inside the `substituteAll` ended up referring to the `out` inside the `substituteAll` derivation. So this was the only solution I could think.
