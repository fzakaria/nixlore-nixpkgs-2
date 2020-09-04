From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netpbm: Fix cross platform build
Date: Fri, 04 Sep 2020 08:02:09 +0000
Message-ID: <97009.rc483455309@nixpkgs.nixlore.dev>
In-Reply-To: <97009.rc483246862@nixpkgs.nixlore.dev>
References: <97009@nixpkgs.nixlore.dev> <97009.rc483246862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97009#discussion_r483455309
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/netpbm/default.nix b/pkgs/tools/graphics/netpbm/default.nix
> @@ -27,16 +28,43 @@ stdenv.mkDerivation {
> [...]
>  
> +
>    nativeBuildInputs = [
>      pkgconfig
>      flex
>      makeWrapper
> +    libpng  # for libpng-config
> +    libxml2 # for xml2-config

You are right, for some reason, I can't reproduce it any longer.
Pushed an update to remove these.
