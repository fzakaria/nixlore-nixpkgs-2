From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input-leap: init at unstable-2023-05-24
Date: Mon, 29 May 2023 20:14:44 +0000
Message-ID: <216003.rc1209539742@nixpkgs.nixlore.dev>
In-Reply-To: <216003.rc1197902389@nixpkgs.nixlore.dev>
References: <216003@nixpkgs.nixlore.dev> <216003.rc1197902389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216003#discussion_r1209539742
X-GitHub-Login: Twey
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

I think we still want to substitute in the full store path of the `input-leap` binary, unless we want to make it a propagated input?
