From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kicad: 5.1.9 -> 5.1.10; plus bunch of cleanup
Date: Fri, 23 Apr 2021 03:47:51 +0000
Message-ID: <119986.rc618919386@nixpkgs.nixlore.dev>
In-Reply-To: <119986.patch.e2661b00f7b8@nixpkgs.nixlore.dev>
References: <119986@nixpkgs.nixlore.dev> <119986.patch.e2661b00f7b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119986#discussion_r618919386
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -15,58 +15,76 @@
> [...]
> +    # kicad.cpp and single_top.cpp no longer force x11,
> +    # their substitution is kept for backwards compatibility
> +    for f in kicad/kicad.cpp common/single_top.cpp libs/kiplatform/gtk/environment.cpp; do
> +      substituteInPlace $f --replace "x11" "wayland"
> +    done
>    '';
>  
>    makeFlags = optional (debug) [ "CFLAGS+=-Og" "CFLAGS+=-ggdb" ];

i just spotted this should be `optionals`

i'll squash a few of the minor commits along with this correction into a "minor cleanup" commit
