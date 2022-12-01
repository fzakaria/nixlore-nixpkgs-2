From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sony-headphones-client: fix build for aarch64
Date: Thu, 01 Dec 2022 16:09:18 +0000
Message-ID: <201971.rc1037305376@nixpkgs.nixlore.dev>
In-Reply-To: <201971.rc1037301533@nixpkgs.nixlore.dev>
References: <201971@nixpkgs.nixlore.dev> <201971.rc1037301533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201971#discussion_r1037305376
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

yes it is.
The problem is, that the patch itself is referring to the file `Client/Constants.h`.
Due to the changed `sourceRoot` into the `Client` folder, the path does not match... Therefore I had to adjust the path manually.

Fetching the commit while pulling the source needs the least effort, the least changes, but is unusual for other contributors.

That was what i proposed before.
