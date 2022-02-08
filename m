From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linthesia: init at 0.8.0
Date: Tue, 08 Feb 2022 11:33:31 +0000
Message-ID: <157455.rc801535500@nixpkgs.nixlore.dev>
In-Reply-To: <157455.patch.1c583d89e056@nixpkgs.nixlore.dev>
References: <157455@nixpkgs.nixlore.dev> <157455.patch.1c583d89e056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157455#discussion_r801535500
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/SDL2_ttf/2.0.15.nix b/pkgs/development/libraries/SDL2_ttf/2.0.15.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  configureFlags = lib.optional stdenv.isDarwin "--disable-sdltest";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ SDL2 freetype libGL ]
> +    ++ lib.optional stdenv.isDarwin darwin.libobjc;

darwin shouldn't be used as an input like pkgs.
