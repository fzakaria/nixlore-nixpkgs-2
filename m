From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input-leap: init at unstable-2023-05-24
Date: Sat, 17 Jun 2023 18:10:34 +0000
Message-ID: <216003.rc1233104613@nixpkgs.nixlore.dev>
In-Reply-To: <216003.rc1197902389@nixpkgs.nixlore.dev>
References: <216003@nixpkgs.nixlore.dev> <216003.rc1197902389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216003#discussion_r1233104613
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/input-leap/default.nix b/pkgs/applications/misc/input-leap/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    curl qtbase avahiWithLibdnssdCompat
> +  ] ++ (with xorg; [
> +    libX11 libXext libXtst libXinerama libXrandr libXdmcp libICE libSM
> +  ]);
> +  nativeBuildInputs = [ pkgconfig cmake wrapGAppsHook qttools ];
> +
> +  postFixup = ''
> +    substituteInPlace "$out/share/applications/input-leap.desktop" --replace "Exec=barrier" "Exec=$out/bin/input-leap"

No, that works - it's just that the previous revision was using the `barrier` binary.
