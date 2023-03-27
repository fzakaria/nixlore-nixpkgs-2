From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtcreator-qt6: init at 9.0.2
Date: Mon, 27 Mar 2023 08:08:17 +0000
Message-ID: <223216.rc1148939153@nixpkgs.nixlore.dev>
In-Reply-To: <223216.rc1148915808@nixpkgs.nixlore.dev>
References: <223216@nixpkgs.nixlore.dev> <223216.rc1148915808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223216#discussion_r1148939153
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/litehtml/default.nix b/pkgs/development/libraries/litehtml/default.nix
> @@ -16,6 +16,12 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> +  # Don't search for non-existant gumbo cmake config
> +  postPatch = ''
> +    substituteInPlace cmake/litehtmlConfig.cmake \
> +      --replace "find_dependency(gumbo)" ""
> +  '';
> +

I mean why is this in a pr that isn't about litehtml and doesn't touch anything else in its closure

Also it isn't failing: https://hydra.nixos.org/build/213914327
