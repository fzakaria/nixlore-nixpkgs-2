From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostapd-mana: init at 2.6.5
Date: Thu, 18 Aug 2022 17:46:49 +0000
Message-ID: <186986.rc949430190@nixpkgs.nixlore.dev>
In-Reply-To: <186986.rc949363333@nixpkgs.nixlore.dev>
References: <186986@nixpkgs.nixlore.dev> <186986.rc949363333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186986#discussion_r949430190
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/hostapd-mana/default.nix b/pkgs/tools/networking/hostapd-mana/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  '';
> +
> +  configurePhase = ''
> +    cd hostapd
> +    cp -v defconfig .config
> +    echo "$extraConfig" >> .config
> +    substituteInPlace Makefile --replace /usr/local $out
> +    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE $(pkg-config --cflags libnl-3.0)"

Not 100% sure if there's a clean way to do this. The vanilla `hostapd` derivation has the same issue. Given that it works fine if you shorten it to `libnl-3`, is there a clean way to get `"3"` out of `libnl.version` which is `"3.7.0"`?
