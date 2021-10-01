From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unrar: 5.9.2 -> 6.0.7
Date: Fri, 01 Oct 2021 01:40:49 +0000
Message-ID: <140098.rc719881209@nixpkgs.nixlore.dev>
In-Reply-To: <140098.rc719870554@nixpkgs.nixlore.dev>
References: <140098@nixpkgs.nixlore.dev> <140098.rc719870554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140098#discussion_r719881209
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/unrar/default.nix b/pkgs/tools/archivers/unrar/default.nix
> @@ -17,21 +17,29 @@ stdenv.mkDerivation rec {
> [...]
>      make unrar
> -    make clean
> +    mv unrar bin
> +
>      make lib
> +    mv libunrar.so bin
> +
> +    make clean

Ah, understood what you meant.

But still, I think we need it to avoid copying unnecessary things at the output. At most it doesn't hurt.
