From: "betodealmeida" <betodealmeida@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] argotlunar: init at 2.1.0
Date: Tue, 01 Aug 2023 01:47:08 +0000
Message-ID: <246251.rc1280032345@nixpkgs.nixlore.dev>
In-Reply-To: <246251.rc1278643377@nixpkgs.nixlore.dev>
References: <246251@nixpkgs.nixlore.dev> <246251.rc1278643377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246251#discussion_r1280032345
X-GitHub-Login: betodealmeida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/argotlunar/default.nix b/pkgs/applications/audio/argotlunar/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    pkgs.xorg.libXrandr
> +    pkgs.xorg.libXinerama
> +    pkgs.xorg.libxshmfence
> +    pkgs.xorg.libXext
> +    pkgs.xorg.libXcursor
> +  ];
> +
> +  configurePhase = ''

I tried removing the configure and the build phase (both and either one), and the build would fail. It seems like some paths are hardcoded in the upstream repo:

https://github.com/mourednik/argotlunar/blob/1527d5dd753a7af32600ac677337469bbf1d40cd/JUCE/tools/Makefile#L60

And without specifying `cmake-build` it fails because it looks for files in the non-existing directory.
