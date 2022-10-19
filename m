From: "wentam" <wentam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proycon-wayout: init at 0.1.3
Date: Wed, 19 Oct 2022 08:17:14 +0000
Message-ID: <192871.rc999097458@nixpkgs.nixlore.dev>
In-Reply-To: <192871.rc998948721@nixpkgs.nixlore.dev>
References: <192871@nixpkgs.nixlore.dev> <192871.rc998948721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192871#discussion_r999097458
X-GitHub-Login: wentam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/proycon-wayout/default.nix b/pkgs/tools/wayland/proycon-wayout/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    repo = "wayout";
> +    rev = version;
> +    sha256 = "sha256-pxHz8y63xX9I425OG0jPvQVx4mAbTYHxVMMkfjZpURo=";
> +  };
> +
> +  depsBuildBuild = [ pkg-config ];
> +  nativeBuildInputs = [ scdoc ninja meson cmake pkg-config wayland-scanner ];
> +  buildInputs = [ wayland-protocols wayland cairo pango wayland-scanner ];

 `strictDeps = true` didn't change anything, but wayland-scanner removed from buildInputs, seems to be working fine both cross-compile and native.
