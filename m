From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] febio-studio: init at 1.6.1
Date: Mon, 14 Feb 2022 19:21:38 +0000
Message-ID: <159212.rc806166113@nixpkgs.nixlore.dev>
In-Reply-To: <159212.patch.4e60a4823b67@nixpkgs.nixlore.dev>
References: <159212@nixpkgs.nixlore.dev> <159212.patch.4e60a4823b67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159212#discussion_r806166113
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/febio-studio/default.nix b/pkgs/applications/science/biology/febio-studio/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    "-DUSE_FFMPEG=Off"
> +    "-DUSE_MMG=Off"
> +    "-DUSE_TETGEN=Off"
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/
> +    cp -R bin $out/

is there no install target?

you might what to add `runHook preInstall` and `postInstall` at the beginning and end of this.
