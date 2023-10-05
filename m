From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] staging-next fixes
Date: Thu, 05 Oct 2023 23:32:41 +0000
Message-ID: <259253.rc1348102889@nixpkgs.nixlore.dev>
In-Reply-To: <259253.patch.6f54a1fd5cac@nixpkgs.nixlore.dev>
References: <259253@nixpkgs.nixlore.dev> <259253.patch.6f54a1fd5cac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259253#discussion_r1348102889
X-GitHub-Login: Artturin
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

@AndersonTorres @vrthra There's failures related to this in many waf packages because they vendor waflib
