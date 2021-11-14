From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bullet: 2.87 -> 3.17
Date: Sun, 14 Nov 2021 08:56:43 +0000
Message-ID: <145385.rc748823257@nixpkgs.nixlore.dev>
In-Reply-To: <145385.rc748169338@nixpkgs.nixlore.dev>
References: <145385@nixpkgs.nixlore.dev> <145385.rc748169338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145385#discussion_r748823257
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bullet/default.nix b/pkgs/development/libraries/bullet/default.nix
> @@ -4,21 +4,19 @@
> [...]
> +    sha256 = "sha256-uQ4X8F8nmagbcFh0KexrmnhHIXFSB3A1CCnjPVeHL3Q=";
>    };
>  
>    nativeBuildInputs = [ cmake ];
>    buildInputs = lib.optionals stdenv.isLinux [ libGLU libGL freeglut ]
>      ++ lib.optionals stdenv.isDarwin [ Cocoa OpenGL ];
>  
> -  patches = [ ./gwen-narrowing.patch ];

Changed it. Didn't tested compilation on aarch64 thought (mostly because it's really slow with the qemu emulation, but will leave it run later, when I won't need my computer (if the CI didn't tested it before, I mean)).
