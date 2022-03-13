From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _7zz: correct license
Date: Sun, 13 Mar 2022 13:24:33 +0000
Message-ID: <163999.rc825448394@nixpkgs.nixlore.dev>
In-Reply-To: <163999.patch.f3ecde0d9661@nixpkgs.nixlore.dev>
References: <163999@nixpkgs.nixlore.dev> <163999.patch.f3ecde0d9661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163999#discussion_r825448394
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/7zz/default.nix b/pkgs/tools/archivers/7zz/default.nix
> @@ -14,17 +24,25 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  nativeBuildInputs = [ p7zip ] ++ lib.optionals useUasm [ uasm ];
> +  nativeBuildInputs = lib.optionals useUasm [ uasm ];
> +
> +  # in addition to the make var, also remove Compress/Rar* code to be safe
> +  postPatch = lib.optionalString (!enableUnfree) ''
> +    rm -rf ../../Compress/Rar*
> +  '';

this might be overkill but it shouldn't hurt :shrug:
