From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] staging-next fixes
Date: Fri, 06 Oct 2023 01:31:04 +0000
Message-ID: <259253.rc1348155467@nixpkgs.nixlore.dev>
In-Reply-To: <259253.rc1348102889@nixpkgs.nixlore.dev>
References: <259253@nixpkgs.nixlore.dev> <259253.rc1348102889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259253#discussion_r1348155467
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aubio/default.nix b/pkgs/development/libraries/aubio/default.nix
> @@ -18,6 +18,13 @@ stdenv.mkDerivation rec {
> [...]
>    wafFlags = lib.optional (stdenv.buildPlatform != stdenv.hostPlatform) "--disable-tests";
>  
> +  postPatch = ''
> +    # U was removed in python 3.11 because it had no effect
> +    substituteInPlace waflib/*.py \
> +      --replace "m='rU" "m='r" \
> +      --replace "'rU'" "'r'"
> +  '';

aubio in github is a bit different:

https://github.com/aubio/aubio
