From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clipqr: init at 1.0.0
Date: Fri, 22 Jul 2022 09:26:30 +0000
Message-ID: <182222.rc927469436@nixpkgs.nixlore.dev>
In-Reply-To: <182222.rc927142331@nixpkgs.nixlore.dev>
References: <182222@nixpkgs.nixlore.dev> <182222.rc927142331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182222#discussion_r927469436
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/clipqr/default.nix b/pkgs/applications/misc/clipqr/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    libGL
> +    mesa
> +    xorg.libX11.dev
> +    xorg.libXcursor
> +    xorg.libXext.dev
> +    xorg.libXi
> +    xorg.libXinerama
> +    xorg.libXrandr

Something like this:
```nix
{ lib
, fetchFromGitHub
, ....... etc
, libX11
, libXcursor
, ..... etc
}: ...... etc

stdenv.mkDerivation rec {
..... etc
  buildInputs = [
    libX11
    libXcursor
  ]; 
```
