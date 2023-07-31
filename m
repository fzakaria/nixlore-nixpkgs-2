From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] argotlunar: init at 2.1.0
Date: Mon, 31 Jul 2023 00:13:37 +0000
Message-ID: <246251.rc1278643377@nixpkgs.nixlore.dev>
In-Reply-To: <246251.patch.357bb3159cf4@nixpkgs.nixlore.dev>
References: <246251@nixpkgs.nixlore.dev> <246251.patch.357bb3159cf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246251#discussion_r1278643377
X-GitHub-Login: delroth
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

I'm surprised that you need this and the `buildPhase` -- having `cmake` as part of your deps should make everything work automagically. Can you clarify what doesn't work with the standard configurePhase/buildPhase?
