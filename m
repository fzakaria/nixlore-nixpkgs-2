From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mir: init at 2.11.0
Date: Sun, 15 Jan 2023 22:05:07 +0000
Message-ID: <207534.rc1070699149@nixpkgs.nixlore.dev>
In-Reply-To: <207534.rc1070558847@nixpkgs.nixlore.dev>
References: <207534@nixpkgs.nixlore.dev> <207534.rc1070558847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207534#discussion_r1070699149
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mir/default.nix b/pkgs/servers/mir/default.nix
> @@ -0,0 +1,129 @@
> [...]
> +
> +  postPatch = ''
> +    # Fix error broken path found in pc file ("//")
> +    for f in $(find . -name '*.pc.in') ; do
> +      substituteInPlace $f \
> +        --replace "/@CMAKE_INSTALL_LIBDIR@" "@CMAKE_INSTALL_LIBDIR@" \
> +        --replace "/@CMAKE_INSTALL_INCLUDEDIR@" "@CMAKE_INSTALL_INCLUDEDIR@"
> +    done

https://github.com/MirServer/mir/pull/2786, should be cherry-pickable onto 2.11.0.
