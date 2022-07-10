From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: refactor
Date: Sun, 10 Jul 2022 22:16:06 +0000
Message-ID: <180889.rc917453486@nixpkgs.nixlore.dev>
In-Reply-To: <180889.patch.643c72495e46@nixpkgs.nixlore.dev>
References: <180889@nixpkgs.nixlore.dev> <180889.patch.643c72495e46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180889#discussion_r917453486
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boehm-gc/default.nix b/pkgs/development/libraries/boehm-gc/default.nix
> @@ -22,22 +27,22 @@ stdenv.mkDerivation rec {
> [...]
> +  ++ lib.optional enableLargeConfig "--enable-large-config";
>  
> -  nativeBuildInputs =
> -    lib.optional stdenv.hostPlatform.isMinGW autoreconfHook;
> +  nativeBuildInputs = lib.optional stdenv.hostPlatform.isMinGW autoreconfHook;
>  
> -  doCheck = true; # not cross;
> +  doCheck = true; # not cross

Nit: I think 'not cross' is implied, no need to keep it here
