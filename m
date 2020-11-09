From: "lightdiscord" <lightdiscord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-bridge: 1.2.3-1 -> 1.5.0
Date: Mon, 09 Nov 2020 17:10:54 +0000
Message-ID: <103037.rc519978130@nixpkgs.nixlore.dev>
In-Reply-To: <103037.rc519971446@nixpkgs.nixlore.dev>
References: <103037@nixpkgs.nixlore.dev> <103037.rc519971446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103037#discussion_r519978130
X-GitHub-Login: lightdiscord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonmail-bridge/default.nix b/pkgs/applications/networking/protonmail-bridge/default.nix
> @@ -1,73 +1,42 @@
> [...]
> +  buildInputs = [ libsecret ];
>  
> -    cp -r usr/lib/protonmail/bridge/protonmail-bridge $out/lib
> -    cp -r usr/share $out
> -
> -    ln -s $out/lib/protonmail-bridge $out/bin/protonmail-bridge
> +  buildPhase = ''
> +    make BRIDGE_APP_VERSION='${version}-git' build-nogui

It was to stay consistent with what is present [here](https://github.com/ProtonMail/proton-bridge/blob/br-1.4.5/Makefile#L13).
