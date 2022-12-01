From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sony-headphones-client: fix build for aarch64
Date: Thu, 01 Dec 2022 17:10:02 +0000
Message-ID: <201971.rc1037369896@nixpkgs.nixlore.dev>
In-Reply-To: <201971.rc1037301533@nixpkgs.nixlore.dev>
References: <201971@nixpkgs.nixlore.dev> <201971.rc1037301533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201971#discussion_r1037369896
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sony-headphones-client/default.nix b/pkgs/applications/audio/sony-headphones-client/default.nix
> @@ -19,10 +19,9 @@ stdenv.mkDerivation rec {
> [...]
>    cmakeFlags = [ "-Wno-dev" ];
>  
> -  postPatch = ''
> -    substituteInPlace Constants.h \
> -      --replace "UNKNOWN = -1" "// UNKNOWN removed since it doesn't fit in char"
> -  '';
> +  patches = [
> +    ./fix-aarch64.patch

please consider this provided change as a fix. All other solutions will have much more changes.
