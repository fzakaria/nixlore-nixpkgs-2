From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lightdm-slick-greeter: init at 1.5.9
Date: Sun, 07 Aug 2022 12:05:31 +0000
Message-ID: <184409.rc939656786@nixpkgs.nixlore.dev>
In-Reply-To: <184409.patch.81e4c5cc151b@nixpkgs.nixlore.dev>
References: <184409@nixpkgs.nixlore.dev> <184409.patch.81e4c5cc151b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184409#discussion_r939656786
X-GitHub-Login: bobby285271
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

We can probably move this to `preAutoreconf`.
