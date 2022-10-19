From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proycon-wayout: init at 0.1.3
Date: Wed, 19 Oct 2022 05:13:21 +0000
Message-ID: <192871.rc998949033@nixpkgs.nixlore.dev>
In-Reply-To: <192871.patch.46539f80fd65@nixpkgs.nixlore.dev>
References: <192871@nixpkgs.nixlore.dev> <192871.patch.46539f80fd65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192871#discussion_r998949033
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/proycon-wayout/default.nix b/pkgs/tools/wayland/proycon-wayout/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    sha256 = "sha256-pxHz8y63xX9I425OG0jPvQVx4mAbTYHxVMMkfjZpURo=";
> +  };
> +
> +  depsBuildBuild = [ pkg-config ];
> +  nativeBuildInputs = [ scdoc ninja meson cmake pkg-config wayland-scanner ];
> +  buildInputs = [ wayland-protocols wayland cairo pango wayland-scanner ];
> +
> +  fixupPhase = ''

Overwriting this phase is forbidden. Use postFixup. Aldo why do we must rename the package? Do people actually use both?
