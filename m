From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darknet: init at 2022-05-05
Date: Mon, 05 Sep 2022 13:34:42 +0000
Message-ID: <170794.rc962914843@nixpkgs.nixlore.dev>
In-Reply-To: <170794.patch.2ef923849fa3@nixpkgs.nixlore.dev>
References: <170794@nixpkgs.nixlore.dev> <170794.patch.2ef923849fa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170794#discussion_r962914843
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/darknet/default.nix b/pkgs/misc/darknet/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    "DEBUG=${bool2str enableDebug}" # is there any nixpkgs specific way to enable debugging that could propagate to this?
> +  ];
> +
> +  installPhase = ''
> +    mkdir $out/{bin,lib} -p
> +    install -m 755 darknet $out/bin
> +    install -m 755 libdarknet.a $out/lib
> +    install -m 755 libdarknet.so $out/lib

Maybe this would be better exposed in the `$lib` output instead of `$out/lib`. That is, if this derivations is expected to be linked to other derivations, this would avoid needing to download the whole other files from the package just for a few static/object files.
