From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beam-modules: deprecate phases
Date: Tue, 17 Aug 2021 03:01:49 +0000
Message-ID: <134355.rc689998684@nixpkgs.nixlore.dev>
In-Reply-To: <134355.patch.00f496e98755@nixpkgs.nixlore.dev>
References: <134355@nixpkgs.nixlore.dev> <134355.patch.00f496e98755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134355#discussion_r689998684
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/fetch-rebar-deps.nix b/pkgs/development/beam-modules/fetch-rebar-deps.nix
> @@ -1,27 +1,33 @@
> [...]
>  
>  stdenv.mkDerivation ({
> -  name = "rebar-deps-${name}-${version}";
> +  pname = "rebar-deps-${name}";
> +  inherit version;
>  
> -  phases = [ "downloadPhase" "installPhase" ];
> +  dontUnpack = true;

same here.
