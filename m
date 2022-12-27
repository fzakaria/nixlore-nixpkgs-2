From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongoose: unbreak on aarch64-darwin
Date: Tue, 27 Dec 2022 12:31:26 +0000
Message-ID: <207945.rc1057652311@nixpkgs.nixlore.dev>
In-Reply-To: <207945.rc1057633854@nixpkgs.nixlore.dev>
References: <207945@nixpkgs.nixlore.dev> <207945.rc1057633854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207945#discussion_r1057652311
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/mongoose/default.nix b/pkgs/development/libraries/science/math/mongoose/default.nix
> @@ -16,17 +19,27 @@ stdenv.mkDerivation rec {
> [...]
> +    })
> +  ];
> +
>    nativeBuildInputs = [
>      cmake
>    ];
>  
> +  cmakeFlags = lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [

Done. Thanks!
