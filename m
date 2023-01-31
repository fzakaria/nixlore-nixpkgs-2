From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latte-dock: unstable-2022-09-06 -> unstable-2023-03-31
Date: Tue, 31 Jan 2023 22:00:47 +0000
Message-ID: <213619.rc1092527959@nixpkgs.nixlore.dev>
In-Reply-To: <213619.rc1091227093@nixpkgs.nixlore.dev>
References: <213619@nixpkgs.nixlore.dev> <213619.rc1091227093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213619#discussion_r1092527959
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/latte-dock/default.nix b/pkgs/applications/misc/latte-dock/default.nix
> @@ -1,30 +1,32 @@
> [...]
> -    rev = "cd36798a61a37652eb549d7dfcdf06d2028eddc4";
> -    sha256 = "sha256-X2PzI2XJje4DpPh7gTtYnMIwerR1IDY53HImvEtFmF4=";
> +    rev = "159496edc0609c953a813a41844bbb4f0ee22db4";
> +    sha256 = "sha256-WqAlnwD/Q7+OUf2MuJfsFkruYQnlYahRCm1p+1zu8eA=";
>    };
>  
> -  buildInputs = [ plasma-framework plasma-wayland-protocols qtwayland xorg.libpthreadstubs xorg.libXdmcp xorg.libSM wayland ];
> +  buildInputs = [ plasma-framework plasma-wayland-protocols qtwayland xorg.libpthreadstubs xorg.libXdmcp xorg.libSM wayland kde-cli-tools ];

JFYI, the point of `buildInputs` is that they are "present" when the build is running. They become runtime dependencies (i.e. part of the closure of the output) iff the output of the build contains references to paths within them.
