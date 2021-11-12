From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bullet: 2.87 -> 3.17
Date: Fri, 12 Nov 2021 11:16:31 +0000
Message-ID: <145385.rc748171843@nixpkgs.nixlore.dev>
In-Reply-To: <145385.rc748169338@nixpkgs.nixlore.dev>
References: <145385@nixpkgs.nixlore.dev> <145385.rc748169338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145385#discussion_r748171843
X-GitHub-Login: aforemny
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

Actually, this was introduced by 9ab77680b6a56304f04d5c5266663d7c622d5491 and we should test whether this is still required for building on aarch64 or not.
