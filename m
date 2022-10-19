From: "wentam" <wentam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proycon-wayout: init at 0.1.3
Date: Wed, 19 Oct 2022 08:18:20 +0000
Message-ID: <192871.rc999098709@nixpkgs.nixlore.dev>
In-Reply-To: <192871.rc998949256@nixpkgs.nixlore.dev>
References: <192871@nixpkgs.nixlore.dev> <192871.rc998949256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192871#discussion_r999098709
X-GitHub-Login: wentam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/proycon-wayout/default.nix b/pkgs/tools/wayland/proycon-wayout/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  nativeBuildInputs = [ scdoc ninja meson cmake pkg-config wayland-scanner ];
> +  buildInputs = [ wayland-protocols wayland cairo pango wayland-scanner ];
> +
> +  fixupPhase = ''
> +    mv $out/bin/wayout $out/bin/proycon-wayout # avoid conflict with shinyzenith/wayout
> +  '';
> +
> +  patches = [ ./remove-werror.patch ]; # Build fails with -Werror

Now uses substituteInPlace.
