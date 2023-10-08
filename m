From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spice-autorandr: init at 0.0.2
Date: Sun, 08 Oct 2023 19:00:53 +0000
Message-ID: <259784.rc1349761786@nixpkgs.nixlore.dev>
In-Reply-To: <259784.r1663532065@nixpkgs.nixlore.dev>
References: <259784@nixpkgs.nixlore.dev> <259784.r1663532065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259784#discussion_r1349761786
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/spice-autorandr/default.nix b/pkgs/applications/misc/spice-autorandr/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ autoconf automake libX11 libXrandr ];
> +  buildPhase = ''
> +    autoreconf -is
> +    ./configure
> +    make
> +  '';

This looks very much like the normal buildphase. Doe it not work when you just omit `buildPhase` here ?
