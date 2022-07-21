From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clipqr: init at 1.0.0
Date: Thu, 21 Jul 2022 22:12:59 +0000
Message-ID: <182222.rc927142331@nixpkgs.nixlore.dev>
In-Reply-To: <182222.patch.4f010615bd29@nixpkgs.nixlore.dev>
References: <182222@nixpkgs.nixlore.dev> <182222.patch.4f010615bd29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182222#discussion_r927142331
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/clipqr/default.nix b/pkgs/applications/misc/clipqr/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    libGL
> +    mesa
> +    xorg.libX11.dev
> +    xorg.libXcursor
> +    xorg.libXext.dev
> +    xorg.libXi
> +    xorg.libXinerama
> +    xorg.libXrandr

Each X11 library should be imported as an input separately, i.e, `[ libX11 libXcurosor libXext ]`. Also, I think that there's no reason to explicitly specify the `dev` output.
