From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] piglit: init at unstable-2020-10-28
Date: Mon, 02 Nov 2020 17:49:19 +0000
Message-ID: <101941.rc516152208@nixpkgs.nixlore.dev>
In-Reply-To: <101941.patch.156fe5442ef5@nixpkgs.nixlore.dev>
References: <101941@nixpkgs.nixlore.dev> <101941.patch.156fe5442ef5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101941#discussion_r516152208
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/waffle/default.nix b/pkgs/development/libraries/waffle/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  cmakeFlags = [ "-Dplatforms=x11,wayland" ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/wflinfo \
> +      --prefix LD_LIBRARY_PATH : ${stdenv.lib.makeLibraryPath [ libGL libglvnd ]}
> +  '';
> +
> +  enableParallelBuilding = true;

Remove, this is enabled by default for `cmake`.
