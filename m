From: "water-sucks" <water-sucks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lightdm-slick-greeter: init at 1.5.9
Date: Mon, 08 Aug 2022 15:22:33 +0000
Message-ID: <184409.rc940369620@nixpkgs.nixlore.dev>
In-Reply-To: <184409.rc939656786@nixpkgs.nixlore.dev>
References: <184409@nixpkgs.nixlore.dev> <184409.rc939656786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184409#discussion_r940369620
X-GitHub-Login: water-sucks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/lightdm-slick-greeter/default.nix b/pkgs/applications/display-managers/lightdm-slick-greeter/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  buildInputs =
> +    [ lightdm gtk3 pixman libcanberra libX11 libXext ]
> +    ++ lib.optionals numlockSupport [ numlockx ];
> +
> +  patchPhase = ''
> +    # intltoolize fails during autoreconfPhase unless this
> +    # directory is created manually.
> +    mkdir m4

Wow, I didn't know this existed. I couldn't find anything about `autoreconfPhase` except for a small section in the nixpkgs manual.
