From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtcreator-qt6: init at 9.0.2
Date: Mon, 27 Mar 2023 07:47:27 +0000
Message-ID: <223216.rc1148915808@nixpkgs.nixlore.dev>
In-Reply-To: <223216@nixpkgs.nixlore.dev>
References: <223216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223216#discussion_r1148915808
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

Why is this here?
